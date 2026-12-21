"""Run model-written SQL safely.

Three independent locks, so one mistake cannot change data:
1. the database file is opened read-only (SQLite URI mode=ro);
2. an authorizer allows only reading (SELECT, reading columns, functions,
   WITH RECURSIVE) and refuses everything else, including PRAGMA and ATTACH;
3. one statement only, a time limit and a row cap.
"""
from __future__ import annotations

import re
import sqlite3
import time
from pathlib import Path

MAX_ROWS = 1000
TIME_LIMIT_S = 10.0

_ALLOWED = {sqlite3.SQLITE_SELECT, sqlite3.SQLITE_READ, sqlite3.SQLITE_FUNCTION}
if hasattr(sqlite3, "SQLITE_RECURSIVE"):
    _ALLOWED.add(sqlite3.SQLITE_RECURSIVE)
else:  # value from sqlite3.h
    _ALLOWED.add(33)


class UnsafeSQL(Exception):
    pass


def _authorizer(action, *_):
    return sqlite3.SQLITE_OK if action in _ALLOWED else sqlite3.SQLITE_DENY


def clean_sql(sql: str) -> str:
    sql = sql.strip()
    sql = re.sub(r"^```(?:sql)?\s*|\s*```$", "", sql, flags=re.I).strip()
    sql = sql.rstrip(";").strip()
    if not re.match(r"^(select|with)\b", sql, re.I):
        raise UnsafeSQL("Only SELECT queries are allowed.")
    if not sqlite3.complete_statement(sql + ";"):
        raise UnsafeSQL("The query is incomplete.")
    return sql


def run(db: Path, sql: str) -> dict:
    sql = clean_sql(sql)
    con = sqlite3.connect(f"file:{db}?mode=ro", uri=True, check_same_thread=False)
    try:
        con.set_authorizer(_authorizer)
        deadline = time.monotonic() + TIME_LIMIT_S
        con.set_progress_handler(lambda: 1 if time.monotonic() > deadline else 0, 10_000)
        try:
            cur = con.execute(sql)  # raises on more than one statement
        except sqlite3.DatabaseError as e:
            if "not authorized" in str(e):
                raise UnsafeSQL("The query tried to do something other than read data.") from e
            if "interrupted" in str(e):
                raise UnsafeSQL(f"The query took longer than {TIME_LIMIT_S:.0f} s and was stopped.") from e
            raise
        columns = [d[0] for d in cur.description or []]
        rows = cur.fetchmany(MAX_ROWS + 1)
    finally:
        con.close()
    truncated = len(rows) > MAX_ROWS
    tidy = lambda v: int(v) if isinstance(v, float) and v.is_integer() and abs(v) < 2**53 else v  # 5.0 -> 5
    return {"sql": sql, "columns": columns, "rows": [[tidy(v) for v in r] for r in rows[:MAX_ROWS]], "truncated": truncated}
