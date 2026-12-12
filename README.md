# data-portfolio

Learning projects for moving into data analytics and data science.

## Setup (macOS, Apple Silicon)

```bash
cd data-portfolio
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
brew install duckdb          # optional: DuckDB command-line shell
python scripts/download_partd.py
jupyter lab                  # then open notebooks/00_setup_check.ipynb
```

## Contents

- `notebooks/00_setup_check.ipynb`: confirms DuckDB and pandas work and loads the Part D data
- `scripts/download_partd.py`: downloads CMS Medicare Part D Spending by Drug
- `sql/week1_partd_questions.sql`: 10 business questions to answer in SQL
- `practice_log.md`: log of SQL practice problems

## Data

CMS [Medicare Part D Spending by Drug](https://data.cms.gov/summary-statistics-on-use-and-payments/medicare-medicaid-spending-by-drug/medicare-part-d-spending-by-drug). The data files are not committed to git.
