# Healthcare Portfolio Project

Python/SQL practice project using [Synthea](https://synthetichealth.github.io/synthea/) synthetic
patient data (~1,163 patients, 18 relational tables covering encounters, conditions, medications,
procedures, observations, claims, etc.) — a realistic stand-in for a claims/EHR data warehouse,
with no privacy restrictions.

## Project structure

```
data/raw/       Synthea CSV exports (gitignored — regenerate with scripts/load_data.py)
data/db/        synthea.db — SQLite database built from the CSVs (gitignored)
sql/            Standalone .sql query files, one per analysis question
notebooks/      Jupyter notebooks that run the .sql files and analyze results in pandas
scripts/        load_data.py — rebuilds the SQLite db from data/raw/*.csv
```

## Setup (already done for you)

- Virtual env at `.venv/` with pandas, jupyter, matplotlib, seaborn installed
- Jupyter kernel registered as **"Healthcare Portfolio (.venv)"**
- `data/db/synthea.db` built from the raw CSVs
- `notebooks/01_getting_started.ipynb` — runs end-to-end, includes a schema overview, a SAS →
  Python/SQL cheat sheet, and two worked examples

## How to run it

```powershell
cd healthcare-portfolio
.venv\Scripts\jupyter notebook
```

Open `notebooks/01_getting_started.ipynb` and select the **"Healthcare Portfolio (.venv)"** kernel
if it isn't already selected.

To rebuild the database after re-downloading or modifying the raw CSVs:

```powershell
.venv\Scripts\python.exe scripts\load_data.py
```

## Workflow going forward

1. Pick a question from the "Follow up questions" list at the bottom of the notebook (or one of your own).
2. Write the SQL as a new file in `sql/`, e.g. `sql/03_chronic_disease_prevalence.sql`.
3. Load it in a notebook cell with `run_sql_file("03_chronic_disease_prevalence.sql")`.
4. Summarize/visualize with pandas + matplotlib/seaborn.
5. Write 2-3 sentences stating the insight, like you'd say it out loud in an interview.

Once you have 4-5 of these, they form a portfolio piece: push the repo (minus `data/` and
`.venv/`, already gitignored) to GitHub with a short project write-up in this README.
