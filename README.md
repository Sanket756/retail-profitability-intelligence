# Retail Profitability & Revenue Intelligence System

An end-to-end retail analytics portfolio project using Python, Excel and PostgreSQL-compatible SQL. It investigates the gap between revenue growth and profitability using the Sample Superstore dataset.

## Business problem
Management needs to understand product-level losses, discount patterns, category and regional performance, customer contribution, seasonality and shipping lead times.

## Key dataset facts
- 9,994 transaction rows; 21 source columns; 5,009 distinct orders; 793 customers.
- Date coverage: 2014-01-03 to 2017-12-30.
- Total sales: $2,297,200.86; total profit: $286,397.02; weighted profit margin: 12.47%.
- 1,871 transaction rows have negative profit.

## Technology
Python, Pandas, NumPy, Matplotlib, Seaborn, OpenPyXL, Jupyter, pytest, Microsoft Excel, PostgreSQL SQL.

## Project structure
`data/`, `notebooks/`, `src/`, `excel/`, `sql/`, `reports/`, `charts/`, `tests/`.

## Analytical workflow
1. Load CSV using Latin-1 encoding.
2. Standardize names, parse dates and numeric columns; report quality; retain negative profits.
3. Engineer calendar, shipping, margin, discount, order-value and customer features.
4. Analyze sales, profit, products, categories, regions, discounts, customers, cohorts and monthly trends.
5. Export a formatted Excel workbook and documented SQL patterns.

## Excel dashboard
The Excel workbook and chart exports were generated during project preparation. They are not currently included in this GitHub upload; the guide describes the intended dashboard setup. PivotTables and slicers must be created in desktop Excel using the guide.

## Actual findings
See `reports/Retail_Business_Insights.md`. Highest-profit category: **Technology**. Lowest-profit subcategory: **Tables** (-$17,725.48). Highest-profit region: **West**; lowest-profit region: **Central**. Above-30% discount band recorded -$125,006.78 profit on $259,543.50 sales (-48.16% weighted margin); this is descriptive, not causal.

## Run locally
```bash
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
pytest -q
```

The raw source dataset and large generated data/binary artifacts are intentionally not included in this initial GitHub upload. See `data/raw/README.md` for source-data setup instructions. Download the processed dataset from your own run or regenerate it using the data preparation workflow before running notebooks that depend on it.

## Limitations
No unit costs, inventory, customer acquisition costs, returns, marketing spend, promised delivery dates or actual delivery dates are supplied. No causal claims are made from discount associations. RFM is relative/descriptive.

## Author
**Sanket Thamke** · [GitHub: Sanket756](https://github.com/Sanket756)

Dataset source: [Kaggle – Sample Superstore](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
