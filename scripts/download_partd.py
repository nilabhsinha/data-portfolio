"""Download CMS Medicare Part D Spending by Drug into data/partd_spending_by_drug.csv.

Source: https://data.cms.gov/summary-statistics-on-use-and-payments/medicare-medicaid-spending-by-drug/medicare-part-d-spending-by-drug
If this script fails, download the CSV from that page by hand and save it to the same path.
"""
from pathlib import Path

import pandas as pd
import requests

API = "https://data.cms.gov/data-api/v1/dataset/7e0b4365-fd63-4a29-8f5e-e0ac9f66a81b/data"
OUT = Path(__file__).resolve().parent.parent / "data" / "partd_spending_by_drug.csv"
PAGE = 5000


def main() -> None:
    rows, offset = [], 0
    while True:
        resp = requests.get(API, params={"size": PAGE, "offset": offset}, timeout=60)
        resp.raise_for_status()
        batch = resp.json()
        if not batch:
            break
        rows.extend(batch)
        offset += len(batch)
        print(f"downloaded {offset:,} rows")
    OUT.parent.mkdir(exist_ok=True)
    pd.DataFrame(rows).to_csv(OUT, index=False)
    print(f"saved {len(rows):,} rows to {OUT}")


if __name__ == "__main__":
    main()
