"""Turn uploaded CSV / Excel files into a SQLite database and describe it for the LLM.

Each CSV becomes one table; each sheet of an Excel file becomes one table.
Column names are cleaned to lowercase snake_case so the model can write SQL
without quoting; the original names are kept for display.
"""
from __future__ import annotations

import json
import re
import sqlite3
import uuid
from pathlib import Path

import pandas as pd

DATA_DIR = Path.home() / "ada-data" / "datasets"
MAX_ROWS_PER_TABLE = 2_000_000


def clean_name(name: str, taken: set[str]) -> str:
    base = re.sub(r"[^0-9a-zA-Z]+", "_", str(name).strip().replace("%", " pct ").replace("#", " no ").lstrip("﻿")).strip("_").lower()
    if not base:
        base = "col"
    if base[0].isdigit():
        base = "c_" + base
    name, i = base, 2
    while name in taken:
        name, i = f"{base}_{i}", i + 1
    taken.add(name)
    return name


def _looks_like_dates(s: pd.Series) -> bool:
    sample = s.dropna().astype(str).head(200)
    if sample.empty or not sample.str.match(r"^\d{4}-\d{1,2}-\d{1,2}|^\d{1,2}[/-]\d{1,2}[/-]\d{2,4}").mean() > 0.9:
        return False
    parsed = pd.to_datetime(sample, errors="coerce", format="mixed", dayfirst=not sample.str.match(r"^\d{4}").all())
    return parsed.notna().mean() > 0.9


def _normalise(df: pd.DataFrame) -> tuple[pd.DataFrame, dict[str, str]]:
    df = df.dropna(how="all").dropna(axis=1, how="all")
    taken: set[str] = set()
    mapping = {}
    for col in df.columns:
        mapping[clean_name(col, taken)] = str(col).lstrip("﻿")
    df.columns = list(mapping)
    for col in df.columns:
        s = df[col]
        if pd.api.types.is_datetime64_any_dtype(s):
            df[col] = s.dt.strftime("%Y-%m-%d").where(s.notna())
        elif s.dtype == object or pd.api.types.is_string_dtype(s):
            stripped = s.astype("string").str.strip()
            # numbers written with commas / currency signs, e.g. "₹1,299";
            # but codes with leading zeros (PIN, phone, "007") stay text
            num = pd.to_numeric(stripped.str.replace(r"[,₹$€£\s]", "", regex=True), errors="coerce")
            leading_zero = stripped.str.match(r"^0\d").fillna(False).any()
            if stripped.notna().sum() and num.notna().sum() == stripped.notna().sum() and not leading_zero:
                df[col] = num
            elif _looks_like_dates(stripped):
                dayfirst = not stripped.dropna().head(200).str.match(r"^\d{4}").all()
                d = pd.to_datetime(stripped, errors="coerce", format="mixed", dayfirst=dayfirst)
                df[col] = d.dt.strftime("%Y-%m-%d").where(d.notna(), stripped)
            else:
                df[col] = stripped
        # Store every number as REAL. SQLite divides INTEGER by INTEGER as whole
        # numbers (5 / 100 = 0), the most common way a generated query goes wrong.
        if pd.api.types.is_numeric_dtype(df[col]) and not pd.api.types.is_bool_dtype(df[col]):
            df[col] = df[col].astype("float64")
    return df, mapping


def read_file(path: Path, original_name: str) -> list[tuple[str, pd.DataFrame]]:
    stem = Path(original_name).stem
    suffix = Path(original_name).suffix.lower()
    if suffix in (".xlsx", ".xlsm", ".xls"):
        sheets = pd.read_excel(path, sheet_name=None)
        many = len(sheets) > 1
        return [(str(sheet) if many else stem, df) for sheet, df in sheets.items()]
    if suffix in (".csv", ".txt", ".tsv"):
        sep = "\t" if suffix == ".tsv" else None
        for enc in ("utf-8-sig", "cp1252"):
            try:
                return [(stem, pd.read_csv(path, sep=sep, engine="python", encoding=enc))]
            except UnicodeDecodeError:
                continue
    raise ValueError(f"{original_name}: only .csv, .tsv, .xlsx and .xls files are supported")


def create_dataset(files: list[tuple[str, Path]], name: str | None = None) -> dict:
    ds_id = uuid.uuid4().hex[:12]
    folder = DATA_DIR / ds_id
    folder.mkdir(parents=True)
    db_path = folder / "data.sqlite"
    con = sqlite3.connect(db_path)
    tables, taken = [], set()
    try:
        for original_name, path in files:
            for table_name, df in read_file(path, original_name):
                if len(df) > MAX_ROWS_PER_TABLE:
                    raise ValueError(f"{original_name} has more than {MAX_ROWS_PER_TABLE:,} rows")
                df, mapping = _normalise(df)
                tname = clean_name(table_name, taken)
                df.to_sql(tname, con, index=False)
                tables.append({"table": tname, "source": original_name, "rows": len(df), "columns": mapping})
        con.commit()
    except Exception:
        con.close()
        for p in folder.iterdir():
            p.unlink()
        folder.rmdir()
        raise
    con.close()
    meta = {"id": ds_id, "name": name or ", ".join(sorted({t["source"] for t in tables})), "tables": tables}
    meta["schema"] = describe(db_path)
    (folder / "meta.json").write_text(json.dumps(meta, indent=1), encoding="utf-8")
    return meta


def load_meta(ds_id: str) -> dict:
    if not re.fullmatch(r"[0-9a-f]{12}", ds_id):
        raise KeyError(ds_id)
    p = DATA_DIR / ds_id / "meta.json"
    if not p.exists():
        raise KeyError(ds_id)
    return json.loads(p.read_text(encoding="utf-8"))


def db_path(ds_id: str) -> Path:
    load_meta(ds_id)
    return DATA_DIR / ds_id / "data.sqlite"


def list_datasets() -> list[dict]:
    if not DATA_DIR.exists():
        return []
    out = []
    for p in sorted(DATA_DIR.glob("*/meta.json"), key=lambda p: p.stat().st_mtime, reverse=True):
        m = json.loads(p.read_text(encoding="utf-8"))
        out.append({"id": m["id"], "name": m["name"], "tables": [{k: t[k] for k in ("table", "rows")} for t in m["tables"]]})
    return out


def describe(path: Path) -> str:
    """Schema text for the prompt: columns, types, example values and ranges."""
    con = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
    lines = []
    try:
        tables = [r[0] for r in con.execute("select name from sqlite_master where type='table' order by name")]
        for t in tables:
            n = con.execute(f'select count(*) from "{t}"').fetchone()[0]
            lines.append(f"TABLE {t}  ({n} rows)")
            for _, col, ctype, *_ in con.execute(f'pragma table_info("{t}")'):
                info = ctype or "TEXT"
                distinct = con.execute(f'select count(distinct "{col}") from "{t}"').fetchone()[0]
                nulls = con.execute(f'select count(*) from "{t}" where "{col}" is null').fetchone()[0]
                if _is_numeric_type(ctype):
                    lo, hi = (_num(v) for v in con.execute(f'select min("{col}"), max("{col}") from "{t}"').fetchone())
                    info = "NUMBER" + f", range {lo} to {hi}"
                    if distinct <= 6:
                        vals = [_num(r[0]) for r in con.execute(f'select distinct "{col}" from "{t}" where "{col}" is not null order by 1')]
                        info += f", values {vals}"
                else:
                    lo, hi = con.execute(f'select min("{col}"), max("{col}") from "{t}"').fetchone()
                    if lo and re.fullmatch(r"\d{4}-\d{2}-\d{2}", str(lo)):
                        info = f"DATE as text YYYY-MM-DD, from {lo} to {hi}"
                    elif distinct <= 15:
                        vals = [r[0] for r in con.execute(f'select distinct "{col}" from "{t}" where "{col}" is not null order by 1')]
                        info += f", values {vals}"
                    else:
                        ex = [r[0] for r in con.execute(f'select distinct "{col}" from "{t}" where "{col}" is not null limit 3')]
                        info += f", {distinct} distinct, e.g. {ex}"
                if nulls:
                    info += f", {nulls} NULL (blank cells are NULL, never '')"
                lines.append(f"  - {col}: {info}")
            lines.append("")
    finally:
        con.close()
    return "\n".join(lines).strip()


def delete_dataset(ds_id: str) -> None:
    load_meta(ds_id)
    import shutil
    shutil.rmtree(DATA_DIR / ds_id)


def _is_numeric_type(ctype: str) -> bool:
    """SQLite type-affinity rules: INT, REAL, FLOAT, DOUBLE, DECIMAL, NUMERIC hold numbers."""
    t = (ctype or "").upper()
    return any(k in t for k in ("INT", "REAL", "FLOA", "DOUB", "DEC", "NUM"))


def _num(v):
    """2.0 -> 2 for display; other values unchanged."""
    return int(v) if isinstance(v, float) and v.is_integer() else v
