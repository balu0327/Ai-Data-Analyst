"""Per-question official verdicts, using the Spider grader's own eval_exec_match.

Run with the grader's environment (~/.venvs/spider-eval):
  python eval/spider_detail.py <name> [graderdb folder]
Adds "official_ok" to spider-<name>-results.json and prints the failures to spider-<name>-fails.txt.
"""
import json
import os
import sys
from pathlib import Path

GRADER = Path.home() / "ada-data" / "spider-eval-src" / "test-suite-sql-eval"
sys.path.insert(0, str(GRADER))
from exec_eval import eval_exec_match  # noqa: E402

HERE = Path(__file__).parent
name = sys.argv[1]
dbroot = Path(sys.argv[2]) if len(sys.argv) > 2 else Path.home() / "ada-data" / "spider-graderdb"
preds = (HERE / f"spider-{name}-pred.sql").read_text(encoding="utf-8").splitlines()
res_path = HERE / f"spider-{name}-results.json"
res = json.loads(res_path.read_text(encoding="utf-8"))
fails = []
for item, pred in zip(res["items"], preds):
    db = str(dbroot / item["db_id"] / f"{item['db_id']}.sqlite")
    gold = " ".join(item["gold"].split())
    ok = eval_exec_match(db, pred, gold, plug_value=False, keep_distinct=False,
                         progress_bar_for_each_datapoint=False) == 1
    item["official_ok"] = ok
    if not ok:
        fails.append(f"#{item['n']} [{item['db_id']}] {item['question']}\n  GOLD: {gold}\n  PRED: {pred}\n"
                     + (f"  ERR: {item['error']}\n" if item.get("error") else ""))
res["summary"]["official_correct"] = sum(i["official_ok"] for i in res["items"])
res_path.write_text(json.dumps(res, indent=1), encoding="utf-8")
(HERE / f"spider-{name}-fails.txt").write_text("\n".join(fails), encoding="utf-8")
print(res["summary"])
