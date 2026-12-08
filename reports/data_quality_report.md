# Data Quality Report

The supplied Sample Superstore data contains 9,994 transaction rows and 21 source columns. The source CSV requires Latin-1 encoding. The pipeline standardizes column names, parses date fields and coerces numeric measures. Negative profit rows are retained because they are meaningful business outcomes.
