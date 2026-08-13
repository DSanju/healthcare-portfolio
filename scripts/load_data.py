"""Load Synthea CSV exports into a single SQLite database for SQL practice."""
import sqlite3
from pathlib import Path

import pandas as pd

RAW_DIR = Path(__file__).resolve().parent.parent / "data" / "raw"
DB_PATH = Path(__file__).resolve().parent.parent / "data" / "db" / "synthea.db"


def main() -> None:
    DB_PATH.parent.mkdir(parents=True, exist_ok=True)
    conn = sqlite3.connect(DB_PATH)

    csv_files = sorted(RAW_DIR.glob("*.csv"))
    if not csv_files:
        raise SystemExit(f"No CSV files found in {RAW_DIR}")

    for csv_path in csv_files:
        table_name = csv_path.stem
        df = pd.read_csv(csv_path, low_memory=False)
        df.to_sql(table_name, conn, if_exists="replace", index=False)
        print(f"Loaded {table_name:<20} {len(df):>8,} rows")

    conn.close()
    print(f"\nDatabase written to {DB_PATH}")


if __name__ == "__main__":
    main()
