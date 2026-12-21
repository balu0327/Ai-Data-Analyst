"""Execution accuracy on eval/questions.json.

A question counts as correct when the model's query returns the same values as
the reference query: every reference column must appear among the model's
columns (extra columns are allowed, e.g. an id next to a name), with the same
number of rows. Order matters only for questions marked "ordered".
Numbers are compared after rounding to 2 decimals.

Usage: python -m eval.run_eval [questions.json] [path-to-folder-of-csv]
"""
from __future__ import annotations

import json
import sqlite3
import sys
import time
from pathlib import Path

from app import analyst, llm, sqlguard, store

HERE = Path(__file__).parent
DEFAULT_DATA = Path.home() / "OneDrive" / "Desktop" / "DataAnalytics-Prep" / "data"


def norm(v):
    if isinstance(v, float):
        v = round(v, 2)
        return int(v) if v == int(v) else v
    return v


def columns(rows, n):
    return [[norm(r[i]) for r in rows] for i in range(n)]


def key(col, ordered):
    return col if ordered else sorted(col, key=lambda v: (v is None, str(type(v)), v if v is not None else 0))


def match(gold, pred, ordered) -> bool:
    # same numbers laid out the other way: one row of k numbers vs k rows of one number each
    if len(gold["rows"]) == 1 and len(pred["rows"]) == len(gold["columns"]) > 1:
        g = sorted(norm(v) for v in gold["rows"][0])
        for i in range(len(pred["columns"])):
            if sorted(norm(r[i]) for r in pred["rows"]) == g:
                return True
    if len(gold["rows"]) != len(pred["rows"]):
        return False
    gcols = columns(gold["rows"], len(gold["columns"]))
    pcols = [key(c, ordered) for c in columns(pred["rows"], len(pred["columns"]))]
    used = set()
    for g in gcols:
        gk = key(g, ordered)
        hit = next((i for i, p in enumerate(pcols) if i not in used and p == gk), None)
        if hit is None:
            return False
        used.add(hit)
    return True


def main():
    qfile = HERE / (sys.argv[1] if len(sys.argv) > 1 else "questions.json")
    data = Path(sys.argv[2]) if len(sys.argv) > 2 else DEFAULT_DATA
    files = [data] if data.is_file() else sorted(p for p in data.iterdir() if p.suffix.lower() in (".csv", ".xlsx"))
    meta = store.create_dataset([(p.name, p) for p in files], "eval run")
    try:
        run(meta, qfile)
    finally:  # never leave the copy behind, even if the run is stopped part way
        store.delete_dataset(meta["id"])


def run(meta, qfile):
    db = store.db_path(meta["id"])
    qs = json.loads(qfile.read_text(encoding="utf-8"))
    results, t0 = [], time.monotonic()
    for q in qs:
        gold = sqlguard.run(db, q["sql"])
        try:
            r = analyst.ask(meta["id"], q["q"], explain=False)
            ok = not r.get("error") and match(gold, r, q.get("ordered", False))
        except (llm.LLMError, sqlite3.Error) as e:
            r, ok = {"sql": "", "error": str(e), "seconds": 0, "attempts": 0}, False
        results.append({"id": q["id"], "level": q["level"], "ok": ok, "q": q["q"], "sql": r["sql"],
                         "error": r.get("error"), "seconds": r["seconds"], "attempts": r["attempts"], "votes": r.get("votes")})
        print(f"{q['id']:>3} {'PASS' if ok else 'FAIL'} {r['seconds']:>5}s  {q['q'][:70]}", flush=True)
    total = len(results)
    passed = sum(r["ok"] for r in results)
    by_level = {}
    for r in results:
        b = by_level.setdefault(r["level"], [0, 0])
        b[0] += r["ok"]; b[1] += 1
    summary = {
        "model": llm.MODEL, "passed": passed, "total": total,
        "by_level": {k: f"{a}/{b}" for k, (a, b) in by_level.items()},
        "median_seconds": sorted(r["seconds"] for r in results)[total // 2],
        "wall_seconds": round(time.monotonic() - t0, 1),
        "fixed_by_retry": sum(1 for r in results if r["ok"] and r["attempts"] > 1),
    }
    print(json.dumps(summary, indent=1))
    out = HERE / f"results-{qfile.stem}-votes{analyst.VOTES}.json"
    out.write_text(json.dumps({"summary": summary, "results": results}, indent=1), encoding="utf-8")


if __name__ == "__main__":
    main()
