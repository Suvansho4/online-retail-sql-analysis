# online-retail-sql-analysis
In this repo i'm using kaggle's tata online retail dataset to analyze data with sql to get the zest of data analysis.

## Dataset
- Source: https://www.kaggle.com/datasets/ishanshrivastava28/tata-online-retail-dataset
- 541909 rows, 8 columns: InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country

## Project Structure
| File | Purpose |
|---|---|
| [sql/01_create_table_and_load.sql](sql/01_create_table_and_load.sql) | Create the staging table and load the CSV |
| [sql/02_explore.sql](sql/02_explore.sql) | Data quality checks (read-only) |

## Data Quality Findings
| Issue | Rows | Share |
|---|---|---|
| Cancelled orders (InvoiceNo starts with `C`) | 9,288 | 1.7% |
| Negative quantity | 10,624 | 2.0% |
| Missing description | 1,454 | 0.3% |
| Zero unit price | 2,519 | 0.5% |
| Missing CustomerID | 135,080 | 24.9% |

- Share Percentage = Rows / Total Rows * 100

## Cleaning Decisions
| Issue | Cleaning Approach | Rows with Issue | Rows Fixed | Remaining  |
|---|---|---|---|---|
| Missing Description | Backfilled using the most frequent uppercase description for each StockCode | 1,454 | 1330 | 124 |
| Backfilling remaining 124 Missing Description | Backfilled using the most frequent lowercase description for remaining StockCode | 124 | 13 | 111 |