/*
    Exploring quality of the raw dataset before data cleaning

    Query Objective :
    - Count of Cancelled transaction
    - Count missing StockCode
    - Count missing Description
    - Count Quantity row that contain Negative quantity
    - Count row with zero UnitPrice or contain Null
    - Count missing Customer ID
    - Count missing Country
*/

SELECT
    SUM(CASE WHEN InvoiceNo LIKE 'C%' THEN 1 ELSE 0 END) as cancelled_order,
    SUM(CASE WHEN StockCode = '' OR StockCode IS NULL THEN 1 ELSE  0 END) as missing_stockcode,
    SUM(CASE WHEN Description = '' OR Description IS NULL THEN 1 ELSE 0 END) as missing_description,
    SUM(CASE WHEN Quantity < 0  THEN 1  ELSE  0 END) as negative_qty,
    SUM(CASE WHEN UnitPrice = 0 OR UnitPrice IS NULL THEN 1 ELSE 0 END) as zero_price,
    SUM(CASE WHEN CustomerID = 0 or CustomerID IS NULL THEN 1 ELSE  0 END) as missing_customerID,
    SUM(CASE WHEN Country IS NULL or Country = '' THEN 1 ELSE 0 END) as missing_country
FROM raw_retail;