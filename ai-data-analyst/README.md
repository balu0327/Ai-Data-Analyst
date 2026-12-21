# AI Data Analyst

Ask questions in plain English about CSV or Excel files. A local model writes a SQLite query,
the app runs it **read-only**, and shows a short answer, a chart, the table and the SQL it used.
Everything runs on this PC: no API, no internet needed after setup.

## Run

Two PowerShell windows:

```powershell
.\start-model.ps1     # llama.cpp server with Qwen2.5-Coder 7B on 127.0.0.1:8081
.\start-app.ps1       # web app on http://127.0.0.1:8765
```

Python packages: `pip install -r requirements.txt` (PyAV is pinned below 16: faster-whisper 1.2 uses an option PyAV 16+ removed).

**Voice questions.** The mic button (or Ctrl+M) records in the browser; the audio goes only to this app, where
Whisper (`faster-whisper`, base.en model, CPU) turns it into text in about 2 s, and the question is asked as if typed.
The table and column names of the open dataset are given to Whisper as hints so data words are recognised.
The model (~145 MB) downloads from Hugging Face on first use and is cached; the app loads it at start-up.
Open the app in Edge or Chrome at `localhost` and allow the microphone once.

## How it works

1. **Upload** (`app/store.py`): each CSV, and each Excel sheet, becomes a SQLite table. Column names
   are cleaned to snake_case. Text that is really numbers ("₹1,299") becomes numbers; dates
   (2025-01-05, 05/01/2025 as day/month) become `YYYY-MM-DD`. Several files in one upload are one
   dataset, so questions can join them.
2. **Schema for the model**: every column with its type, range, and the exact values of short lists
   (e.g. `status: Cancelled, Delivered, Returned`), so the model spells filters correctly.
3. **SQL** (`app/analyst.py`): the model writes one SELECT. If SQLite rejects it, the error goes back
   to the model, up to 2 more tries. The last 2 questions are sent along, so follow-ups like
   "now only for Delhi" work.
4. **Safety** (`app/sqlguard.py`): the file is opened read-only, a SQLite authorizer allows only reads
   (no INSERT/UPDATE/DELETE/DROP/PRAGMA/ATTACH), one statement only, 10 s limit, 1,000-row cap.
5. **Checks**: a "how many / what is the total" question that comes back as a list is sent back to the model once;
   a "no such column" error tells the model which table has that column.
6. **Answer**: the model writes 1–3 sentences from the result rows. Every number in that sentence is
   checked against the rows; if any number is not there, a plain template answer is used instead.
7. **Chart**: one number → big figure; label + numbers → bar chart; months/dates → line chart.

## Accuracy test

**Headline: 47 of 50 (94%) on a locked test, one run** (2026-12-20, Qwen2.5-Coder 7B Q4_K_M, RTX 4060 laptop GPU, median 0.9 s a question).

How it was kept honest:
- **Test data the method never saw:** `eval/data/realty.xlsx`, a synthetic Bangalore real-estate agency (agents,
  properties, leads, site visits, deals; ₹ amounts with Indian commas, dd/mm/yyyy dates, blank cells), made by `eval/make_data.py`.
- **Questions locked first:** `eval/test_realty.json`, 50 questions (15 easy, 20 medium, 15 hard) with hand-written
  reference SQL, fingerprinted in `eval/TEST_LOCK.txt` before the model ever ran on this data. The code and grader were
  fingerprinted too, just before the single run. Result: `eval/results-test_realty-LOCKED-RUN.json`.
- **Tuning used only practice sets:** `dev.json` (store data, 54 questions) and `dev_clinic.json` (synthetic clinic, 30 questions).
- **Grading:** a question passes when the query returns the same values as the reference (column names, extra
  columns and row order are ignored unless the question asks for an order; numbers compared to 2 decimals).

| Set | Score | Status |
|---|---|---|
| **Locked test, realty (50)** | **47/50, 94%** (easy 15/15, medium 18/20, hard 14/15) | honest |
| Clinic practice (30), first run | 24/30, 80% | honest for the method at that time |
| Store, first unseen set (22), first run | 18/22, 82% | honest for v1 |
| Clinic / store practice after tuning | 28/30, 52/54 | tuned on, not a fair measure |

The 3 test misses: an average left out (price per sqft per locality), a discount % with the wrong sign and averaged
the wrong way, team leads shown as IDs with a blank group. Known limit from practice: "which X is highest" returns
one row even when there is a tie.

Caveats: 50 questions means roughly ±7 points of uncertainty (95% range about 84–98%). The data is synthetic and
the questions were written by the same author (Claude) who tuned the prompt, though before seeing any test result. To measure
again, make new data and questions, lock them, and run once:

```powershell
& "$HOME\.venvs\ai-data-analyst\Scripts\python.exe" -m eval.run_eval test_realty.json eval\data\realty.xlsx
```

What made the difference (all general, none specific to a dataset): numbers stored as REAL (SQLite whole-number
division), worked examples on a made-up school schema, a shape check that sends "how many" questions back when they
return a list, and repair hints that name the table holding a missing column. Voting over 5 queries
(`ADA_VOTES=5`) was tested and gave no gain, so it is off by default.

## Public benchmark: Spider

The 94% above uses synthetic data and questions written by the same author. To check against outside data,
the app was run on **Spider 1.0** (Yale, CC BY-SA 4.0), with questions and answers written by Spider's
annotators, graded by Spider's official script (`taoyds/test-suite-sql-eval`, `--etype exec`).
Each Spider database is registered the way an upload is and every question goes through `analyst.ask`
(`eval/run_spider.py`).

**Headline: 78.6% on the Spider test set** (2,147 questions, 40 databases), run once after locking.

| Run | Questions | Easy | Medium | Hard | Extra | **All** |
|---|---|---|---|---|---|---|
| Dev, before tuning (locked, run once) | 1,034 | 91.1% | 84.8% | 64.9% | 43.4% | **76.3%** |
| Dev, after tuning (dev not used for tuning) | 1,034 | 91.5% | 86.1% | 74.1% | 48.8% | **79.4%** |
| **Test, after tuning (locked, run once)** | **2,147** | 90.6% | 83.3% | 70.8% | 61.6% | **78.6%** |

How it was kept honest:
1. First dev run with the app as built (one general fix before any result: `describe()` reads SQLite type
   names like INT/FLOAT/DECIMAL as numbers). Lock: `eval/SPIDER_LOCK.txt`.
2. Tuning used **only Spider's train set**: failures from 300 train questions (seed 2) were sorted by cause;
   general fixes only, then confirmed on a different 300 (seed 3) never looked at: 79.7% → 83.3%.
   - Return only the columns the question asks for (the old "label first, number second" rule made the model
     add the count it sorted by, which Spider marks wrong). New worked example for "which X has the most".
   - No ROUND in SQL; the page already shows at most 2 decimals.
   - Model context 8,192 → 16,384 tokens: one large schema overflowed the prompt.
   - Tried and dropped: asking the model to re-check its column list (it approved its own query every time).
3. Test set, gold file and code fingerprinted in `eval/SPIDER_TEST_LOCK.txt`, then run once.

Side effect on the synthetic sets (repository grader): store 52 → 53/54, real estate 47 → 47/50,
clinic 28 → 26/30. Median 0.7 s per question; the test set took 30 minutes. My own lenient grader
(extra columns allowed) gives 80.4% on test; the official 78.6% is the number to quote. For comparison,
Qwen reports about 82% on Spider dev for this model with a prompt written for Spider.

## Where things are

- Code: this folder. Python environment: `~\.venvs\ai-data-analyst`.
- Uploaded data: `~\ada-data\datasets\<id>\` (kept out of OneDrive).
- Model and llama.cpp: `~\ada-data\models`, `~\ada-data\llama.cpp`.

## Limits

- SQLite only; up to 2 million rows a table, 100 MB a file.
- A 7B model gets some hard questions wrong; the SQL is always shown so it can be checked.
- No login: meant to run on your own PC.
