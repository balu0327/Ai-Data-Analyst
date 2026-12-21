"""Question -> SQL -> rows -> short answer + chart choice."""
from __future__ import annotations

import os
import re
import sqlite3
import time
from concurrent.futures import ThreadPoolExecutor

from . import llm, sqlguard, store

SQL_SYSTEM = """You are a careful data analyst who writes SQLite queries.
Answer the user's question with ONE SQLite SELECT query over the tables below.

Rules:
- Use only the tables and columns listed. Column names are already lowercase snake_case.
- Text values must match the listed values exactly (case and spelling).
- Dates are TEXT 'YYYY-MM-DD'. Use strftime('%Y-%m', col) for months, strftime('%Y', col) for years,
  strftime('%w', col) for weekday (0=Sunday). Compare dates as strings, e.g. col >= '2025-03-01'.
- Give every computed column a short readable alias (total_revenue, order_count, ...).
- Do not ROUND unless the question asks for rounding; the app formats numbers for display. Percentages: 100.0 * part / total.
- SQLite divides integers as integers (5 / 100 = 0). Always divide by a decimal: col / 100.0, 100.0 * a / b.
- Missing values are NULL: test them with IS NULL / IS NOT NULL.
- In a correlated subquery, alias the outer and inner tables differently (e.g. e and x) and compare x.col = e.col.
- "How many X have/did ..." asks for one number: count inside an outer query, e.g. SELECT COUNT(*) FROM (... GROUP BY ... HAVING ...).
- For "top N" / "highest" / "most" use ORDER BY ... DESC LIMIT N (LIMIT 1 if N is not given and one answer is asked for).
- Select exactly the columns the question asks for, in the order it names them. Do not add the count, total or
  value used to rank, sort or filter unless the question asks to see it: "Which X has the most Y" returns only X;
  "each X and its number of Y" returns X and the count.
- If a question needs revenue and there is a price and quantity, revenue = quantity * price.
- "How many <things> do we have" counts the table that lists those things, not a related table.
- "Which X has the highest/most ..." where no number N is given: return every X tied for first,
  e.g. WHERE fee = (SELECT MAX(fee) FROM ...), or HAVING COUNT(*) = (SELECT MAX(c) FROM (...)).
- "Which X ..." questions ignore rows where X is NULL (a blank is not an X).
- Age or duration in years: (julianday(end) - julianday(start)) / 365.25, never year subtraction.
- Return only the SQL inside one ```sql block, no explanation.

Worked examples on a DIFFERENT, made-up schema (students, classes, fees), to show the patterns only:
students(student_id, name, class_id, mentor_id -> students.student_id, joined_on)
classes(class_id, class_name)
fees(fee_id, student_id, paid_on, amount, discount_pct)

Q: How many students paid more than 3 fees?
SELECT COUNT(*) AS student_count FROM (SELECT student_id FROM fees GROUP BY student_id HAVING COUNT(*) > 3);
Q: Fees collected per quarter of 2025
SELECT 'Q' || ((CAST(strftime('%m', paid_on) AS INTEGER) + 2) / 3) AS quarter, SUM(amount) AS total_fees
FROM fees WHERE paid_on >= '2025-01-01' AND paid_on < '2026-01-01' GROUP BY quarter ORDER BY quarter;
Q: List mentors and how many students each one mentors
SELECT m.name AS mentor, COUNT(*) AS student_count FROM students s JOIN students m ON m.student_id = s.mentor_id
GROUP BY m.student_id, m.name;
Q: Net fees after discount for each class
SELECT c.class_name, SUM(f.amount * (1 - f.discount_pct / 100.0)) AS net_fees
FROM fees f JOIN students s ON s.student_id = f.student_id JOIN classes c ON c.class_id = s.class_id GROUP BY c.class_name;
Q: Students who paid more than the average fee of their own class
SELECT DISTINCT s.name FROM students s JOIN fees f ON f.student_id = s.student_id
WHERE f.amount > (SELECT AVG(f2.amount) FROM fees f2 JOIN students s2 ON s2.student_id = f2.student_id WHERE s2.class_id = s.class_id);
Q: Which class has the most students?
SELECT c.class_name FROM students s JOIN classes c ON c.class_id = s.class_id GROUP BY c.class_id, c.class_name
HAVING COUNT(*) = (SELECT MAX(n) FROM (SELECT COUNT(*) AS n FROM students GROUP BY class_id));
Q: How many students do we have?
SELECT COUNT(*) AS student_count FROM students;

Now the real tables:
{schema}"""

ANSWER_SYSTEM = """You explain query results in plain English for a business user.
Write 1-3 short sentences that directly answer the question using ONLY numbers that appear in the result rows.
Plain sentences, no lists. Mention at most the top 3 items.
Do not add a currency symbol or unit unless the question or the column names state it.
Do not mention SQL or tables. Do not invent numbers. If the result is empty, say no matching data was found."""


def _extract_sql(text: str) -> str:
    m = re.search(r"```(?:sql)?\s*(.*?)```", text, re.S | re.I)
    return (m.group(1) if m else text).strip()


VOTES = int(os.environ.get("ADA_VOTES", "1"))  # queries written per question; 1 = no voting
SAMPLE_TEMPERATURE = 0.7


def build_messages(schema: str, question: str, history: list[dict] | None = None) -> list[dict]:
    messages = [{"role": "system", "content": SQL_SYSTEM.format(schema=schema)}]
    for h in (history or [])[-2:]:
        messages += [{"role": "user", "content": h["question"]}, {"role": "assistant", "content": f"```sql\n{h['sql']}\n```"}]
    messages.append({"role": "user", "content": question})
    return messages


def _attempt(db, messages: list[dict], temperature: float, seed: int) -> dict:
    """Write one query and run it; if it fails, show the error to the model (up to 2 repairs)."""
    messages = list(messages)
    sql = _extract_sql(llm.chat(messages, temperature=temperature, seed=seed))
    for attempt in range(1, 4):
        try:
            return {"sql": sql, "attempts": attempt, "result": sqlguard.run(db, sql), "error": None}
        except sqlguard.UnsafeSQL as e:
            error = str(e)
        except sqlite3.Error as e:
            error = f"SQLite error: {e}" + _hint(db, str(e))
        if attempt == 3:
            break
        messages += [
            {"role": "assistant", "content": f"```sql\n{sql}\n```"},
            {"role": "user", "content": f"That query failed: {error}\nWrite a corrected query. Only the SQL block."},
        ]
        sql = _extract_sql(llm.chat(messages, temperature=temperature, seed=seed))
    return {"sql": sql, "attempts": 3, "result": None, "error": error}


def _hint(db, message: str) -> str:
    """For 'no such column: x', say which tables really have x (the model often guesses the wrong table)."""
    m = re.search(r"no such column: (?:\w+\.)?(\w+)", message)
    if not m:
        return ""
    col = m.group(1).lower()
    con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
    try:
        tables = [t for (t,) in con.execute("select name from sqlite_master where type='table'")
                  if col in [r[1].lower() for r in con.execute(f'pragma table_info("{t}")')]]
    finally:
        con.close()
    if tables:
        return f". Column {col} is in table {', '.join(tables)}: join that table."
    return f". There is no column {col} in any table: use only the listed columns."


def wants_one_row(question: str) -> bool:
    q = question.lower().strip()
    asks_number = re.search(r"(\bhow many\b|\bhow much\b|^what is the (total|average|number|percentage|share)|"
                           r"^what percentage|^what share|^total |^average |\bon average\b)", q)
    split = re.search(r"\b(each|per|by|every|for all|list|compare|versus|vs)\b", q)
    return bool(asks_number) and not split


def result_key(result: dict):
    """Same values = same answer, whatever the column names, column order or row order."""
    def norm(v):
        if isinstance(v, float):
            v = round(v, 2)
            return int(v) if v == int(v) else v
        return v
    cols = [tuple(sorted((norm(r[i]) for r in result["rows"]), key=lambda v: (v is None, str(type(v)), str(v))))
            for i in range(len(result["columns"]))]
    return tuple(sorted(cols, key=str))


def ask(ds_id: str, question: str, history: list[dict] | None = None, explain: bool = True,
        votes: int | None = None) -> dict:
    t0 = time.monotonic()
    meta = store.load_meta(ds_id)
    db = store.db_path(ds_id)
    messages = build_messages(meta["schema"], question, history)
    votes = votes or VOTES
    # candidate 0 is the model's single best guess (temperature 0); the others are varied samples
    with ThreadPoolExecutor(max_workers=min(votes, 4)) as pool:
        cands = list(pool.map(lambda i: _attempt(db, messages, 0.0 if i == 0 else SAMPLE_TEMPERATURE, 7 + i),
                              range(votes)))
    ok = [c for c in cands if c["result"] is not None]
    if ok:
        groups: dict = {}
        for c in ok:
            groups.setdefault(result_key(c["result"]), []).append(c)
        # most votes wins; on a tie, prefer the group holding the best guess, then the earliest
        one = wants_one_row(question) and not history
        best = max(groups.values(), key=lambda g: (one and len(g[0]["result"]["rows"]) == 1, len(g),
                                                   any(c is cands[0] for c in g), -cands.index(g[0])))
        chosen = cands[0] if cands[0] in best else best[0]
        agree = len(best)
    else:
        chosen, agree = cands[0], 0

    # Shape check: "how many ... / what is the total ..." wants one row. A list back usually means
    # the model counted per group instead of counting the groups; tell it and let it fix the query.
    if chosen["result"] and wants_one_row(question) and len(chosen["result"]["rows"]) > 1 and not history:
        fixed = _attempt(db, messages + [
            {"role": "assistant", "content": f"```sql\n{chosen['sql']}\n```"},
            {"role": "user", "content": (
                f"That query returns {len(chosen['result']['rows'])} rows, but the question asks for a single answer. "
                "If you counted inside groups, wrap the grouped query and count it: SELECT COUNT(*) FROM (...). "
                "Write the corrected query. Only the SQL block.")}], 0.0, 7)
        if fixed["result"] and len(fixed["result"]["rows"]) == 1:
            chosen = {**fixed, "attempts": chosen["attempts"] + fixed["attempts"]}

    out = {"question": question, "sql": chosen["sql"], "attempts": chosen["attempts"],
           "votes": {"agree": agree, "total": votes}}
    if chosen["error"]:
        out.update(error=chosen["error"], answer=None, columns=[], rows=[], chart=None)
    else:
        result = chosen["result"]
        out.update(result)
        out["chart"] = choose_chart(result["columns"], result["rows"])
        out["answer"] = explain_result(question, result) if explain else None
    out["seconds"] = round(time.monotonic() - t0, 1)
    return out


# ---------- answer text, checked against the rows ----------

def _numbers(text: str) -> list[float]:
    return [float(x.replace(",", "")) for x in re.findall(r"-?\d[\d,]*\.?\d*", text) if x.strip(",.-")]


def _fmt(v) -> str:
    if isinstance(v, float):
        return f"{v:,.2f}".rstrip("0").rstrip(".")
    if isinstance(v, int):
        return f"{v:,}"
    return "(empty)" if v is None else str(v)


def fallback_answer(result: dict) -> str:
    cols, rows = result["columns"], result["rows"]
    if not rows:
        return "No matching data was found."
    if len(rows) == 1 and len(cols) == 1:
        return f"{cols[0].replace('_', ' ').capitalize()}: {_fmt(rows[0][0])}."
    if len(rows) == 1:
        return "; ".join(f"{c.replace('_', ' ')}: {_fmt(v)}" for c, v in zip(cols, rows[0])) + "."
    more = " (first 1,000 shown)" if result["truncated"] else ""
    return f"{len(rows)} rows found{more}. The table and chart below show them."


def explain_result(question: str, result: dict) -> str:
    """Model-written sentence, kept only if every number in it is in the result."""
    rows = result["rows"][:25]
    if not rows:
        return fallback_answer(result)
    table = " | ".join(result["columns"]) + "\n" + "\n".join(" | ".join(_fmt(v) for v in r) for r in rows)
    if len(result["rows"]) > 25:
        table += f"\n... {len(result['rows'])} rows in total"
    try:
        text = llm.chat(
            [{"role": "system", "content": ANSWER_SYSTEM},
             {"role": "user", "content": f"Question: {question}\n\nResult rows:\n{table}"}],
            max_tokens=160,
        ).strip()
    except llm.LLMError:
        return fallback_answer(result)
    # the model likes to add "$"; drop currency signs the user's question and data never used
    context = question + " ".join(result["columns"]) + " ".join(str(v) for r in rows for v in r)
    for sign in "$€£₹":
        if sign not in context:
            text = text.replace(sign, "")
    text = re.sub(r"\s+(?=\d+\.\s)", "\n", text) if re.search(r"\b1\.\s", text) else text
    allowed = set()
    for r in result["rows"]:
        for v in r:
            if isinstance(v, (int, float)):
                allowed |= {round(float(v), 2), round(float(v), 1), round(float(v)), round(float(v), 0)}
            elif isinstance(v, str):
                allowed |= {round(n, 2) for n in _numbers(v)}
    allowed |= {round(n, 2) for n in _numbers(question)}
    allowed |= {float(i) for i in range(1, min(len(result["rows"]), 10) + 1)}  # counts and "1." list numbers
    for n in _numbers(text):
        if not any(abs(n - a) <= max(0.011, abs(a) * 0.0005) for a in allowed):
            return fallback_answer(result)
    return text


# ---------- chart choice ----------

_DATEISH = re.compile(r"^\d{4}(-\d{2}(-\d{2})?)?$")


def choose_chart(columns: list[str], rows: list[list]) -> dict | None:
    if not rows or not columns:
        return None
    if len(rows) == 1 and len(columns) == 1 and isinstance(rows[0][0], (int, float)):
        return {"type": "number", "label": columns[0], "value": rows[0][0]}
    if len(rows) < 2 or len(columns) < 2:
        return None
    numeric = [i for i in range(len(columns)) if all(isinstance(r[i], (int, float)) or r[i] is None for r in rows)]
    labels = [i for i in range(len(columns)) if i not in numeric]
    if not numeric:
        return None
    if labels:
        x = labels[0]
    elif len(numeric) >= 2 and re.search(r"year|month|day|week|hour|date", columns[numeric[0]], re.I):
        x = numeric[0]
        numeric = numeric[1:]
    else:
        return None
    ys = [i for i in numeric if i != x][:3]
    if not ys:
        return None
    xs = [r[x] for r in rows]
    time_axis = all(v is not None and _DATEISH.match(str(v)) for v in xs) or re.search(
        r"month|year|date|week|day", columns[x], re.I
    )
    if time_axis and len(rows) >= 3:
        kind = "line"
    elif len(rows) <= 40:
        kind = "bar"
    else:
        return None
    return {"type": kind, "x": columns[x], "y": [columns[i] for i in ys],
            "points": [[r[x]] + [r[i] for i in ys] for r in rows]}
