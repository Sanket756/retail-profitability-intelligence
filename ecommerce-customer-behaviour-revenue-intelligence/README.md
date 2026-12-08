# E-commerce Customer Behaviour & Revenue Intelligence System

A portfolio project using Python, Pandas, NumPy, Matplotlib, Seaborn, SQL, Excel and Power BI.

## Dataset
The full downloadable project archive contains the 9,994-row Sample Superstore source CSV and generated outputs. This GitHub source bundle omits the raw data and generated binary outputs; copy `data/raw/sample_superstore.csv` from the full project ZIP before running the pipeline. The original public source/licence of the available CSV copy was not independently verified.

## Source bundle
Download `source_bundle.zip` in this folder and extract it. It contains the Python pipeline, SQL scripts, tests, DAX measures, Power BI setup guide, reports and notebook.

## Run
```bash
pip install -r requirements.txt
python src/pipeline.py
python sql/load_sqlite.py
python -m pytest -q
```

## Local verification
3 tests passed. The pipeline produced 9,994 cleaned rows, 5,009 orders, 793 customers, $2,297,200.86 revenue, $286,397.02 profit and 12.47% weighted profit margin. SQL KPI results matched the Python results.

## Power BI
The source bundle includes DAX measures and a Power BI Desktop build guide. A native PBIX file is not included. The full downloadable project ZIP includes the browser-based interactive dashboard and Excel workbook.

## Full deliverable
The complete ZIP delivered with this project contains the raw dataset, processed data, workbook, charts, interactive dashboard, code, SQL, documentation and tests.
