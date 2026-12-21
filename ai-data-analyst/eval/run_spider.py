"""Run the analyst on the public Spider text-to-SQL benchmark (Yale, CC BY-SA 4.0).

Each Spider database is registered as a dataset exactly as the app stores one (copy of the
.sqlite file + schema text from store.describe), then every question goes through analyst.ask
with no changes to the prompt or pipeline. Writes, next to this file:

  spider-<name>-pred.sql   one predicted query per line (official grader input)
  spider-<name>-gold.sql   "gold query <TAB> db_id" per line (official grader input)
  spider-<name>-results.json  per-question details plus a lenient score from eval.run_eval.match

Usage: python -m eval.run_spider <spider_data folder> <dev.json|train_spider.json|test.json>
       [--limit N] [--seed S] [--dbdir database|test_database] [--tag name]
"""
import hashlib
import json
import random
import shutil
import sqlite3
import sys
import time
from pathlib import Path

from app import analyst, sqlguard, store
from eval.run_eval import match

HERE = Path(__file__).parent
FAILED = "SELECT 'no query'"  # placeholder when the app gives no query; always graded wrong


def register(root: Path, db_id: str, dbdir: str = "database") -> str:
    ds_id = hashlib.md5(db_id.encode()).hexdigest()[:12]
    folder = store.DATA_DIR / ds_id
    folder.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(root / dbdir / db_id / f"{db_id}.sqlite", folder / "data.sqlite")
    meta = {"id": ds_id, "name": f"spider {db_id}", "tables": [],
            "schema": store.describe(folder / "data.sqlite")}
    (folder / "meta.json").write_text(json.dumps(meta), encoding="utf-8")
    return ds_id


def main():
    args = sys.argv[1:]
    root, qfile = Path(args[0]), args[1]
    limit = int(args[args.index("--limit") + 1]) if "--limit" in args else None
    seed = int(args[args.index("--seed") + 1]) if "--seed" in args else 0
    dbdir = args[args.index("--dbdir") + 1] if "--dbdir" in args else "database"
    tag = args[args.index("--tag") + 1] if "--tag" in args else ""
    qs = json.loads((root / qfile).read_text(encoding="utf-8"))
    if limit:
        qs = random.Random(seed).sample(qs, limit)
    name = Path(qfile).stem + (f"-{limit}-s{seed}" if limit else "") + (f"-{tag}" if tag else "")

    ids = {}
    out, preds, golds = [], [], []
    ok_lenient = 0
    t0 = time.monotonic()
    try:
        for i, q in enumerate(qs, 1):
            db_id = q["db_id"]
            if db_id not in ids:
                ids[db_id] = register(root, db_id, dbdir)
            ds = ids[db_id]
            try:
                r = analyst.ask(ds, q["question"], explain=False)
            except Exception as e:  # count crashes as wrong, keep going
                r = {"error": f"crash: {e}", "sql": None, "attempts": 0, "seconds": None}
            sql = (r.get("sql") or "").strip()
            pred_line = " ".join(sql.split()) if sql and not r.get("error") else FAILED
            try:
                gold = sqlguard.run(store.db_path(ds), q["query"])
                ok = bool(not r.get("error") and match(gold, r, "order by" in q["query"].lower()))
            except Exception:
                ok = False
            ok_lenient += ok
            preds.append(pred_line)
            golds.append(f"{' '.join(q['query'].split())}\t{db_id}")
            out.append({"n": i, "db_id": db_id, "question": q["question"], "gold": q["query"],
                        "sql": sql, "error": r.get("error"), "attempts": r.get("attempts"),
                        "seconds": r.get("seconds"), "lenient_ok": ok})
            if i % 25 == 0 or i == len(qs):
                print(f"{i}/{len(qs)}  lenient {ok_lenient}/{i}  {time.monotonic() - t0:.0f}s", flush=True)
    finally:
        for ds in ids.values():
            shutil.rmtree(store.DATA_DIR / ds, ignore_errors=True)

    (HERE / f"spider-{name}-pred.sql").write_text("\n".join(preds) + "\n", encoding="utf-8")
    (HERE / f"spider-{name}-gold.sql").write_text("\n".join(golds) + "\n", encoding="utf-8")
    secs = sorted(x["seconds"] for x in out if x["seconds"] is not None)
    summary = {"questions": len(out), "lenient_correct": ok_lenient,
               "errors": sum(1 for x in out if x["error"]),
               "median_seconds": secs[len(secs) // 2] if secs else None,
               "minutes": round((time.monotonic() - t0) / 60, 1)}
    (HERE / f"spider-{name}-results.json").write_text(
        json.dumps({"summary": summary, "items": out}, indent=1), encoding="utf-8")
    print(json.dumps(summary))


if __name__ == "__main__":
    main()
