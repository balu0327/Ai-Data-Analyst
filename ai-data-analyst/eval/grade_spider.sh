#!/usr/bin/env bash
# Official Spider execution accuracy. Usage: eval/grade_spider.sh <name> [graderdb folder] [tables.json]
# <name> is the middle of spider-<name>-pred.sql / -gold.sql in this folder.
E="$(cd "$(dirname "$0")" && pwd)"
DB="${2:-$HOME/ada-data/spider-graderdb}"
TB="${3:-$HOME/ada-data/spider/spider_data/tables.json}"
cd ~/ada-data/spider-eval-src/test-suite-sql-eval && PYTHONIOENCODING=utf-8 ~/.venvs/spider-eval/Scripts/python.exe -W ignore evaluation.py \
  --gold "$(cygpath -w "$E/spider-$1-gold.sql")" --pred "$(cygpath -w "$E/spider-$1-pred.sql")" \
  --db "$(cygpath -w "$DB")" --table "$(cygpath -w "$TB")" --etype exec 2>&1 | tail -4
