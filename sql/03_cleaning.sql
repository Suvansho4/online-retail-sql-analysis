/*
| Issue | Rows | Share |
|---|---|---|
| Cancelled orders (InvoiceNo starts with `C`) | 9,288 | 1.7% |
| Negative quantity | 10,624 | 2.0% |
| Missing description | 1,454 | 0.3% |
| Zero unit price | 2,519 | 0.5% |
| Missing CustomerID | 135,080 | 24.9% |
 */
-- Backfill missing Description
-- for that making temporary table that contains consistent descriptions
/*
  there is a hypothetical problem, 
  and that is only those descriptions that appear most in this table will be selected 
  but what if non-product description win the race
  and in this dataset most of the product description contain uppercase letter and staff adjustment contain lowercase
*/
CREATE TEMPORARY TABLE lookup_desc
SELECT
    StockCode,
    Description
FROM
    (
        SELECT
            Stockcode,
            Description,
            ROW_NUMBER() OVER(
                PARTITION BY StockCode ORDER BY COUNT(*) DESC
            ) as freq
        FROM raw_retail
        WHERE Description != '' AND Description IS NOT NULL 
        AND BINARY (Description) = BINARY UPPER (Description)
        GROUP BY StockCode, Description  
    ) t 
WHERE freq = 1;

UPDATE raw_retail r
JOIN lookup_desc l
ON r.StockCode = l.StockCode
SET r.Description = l.Description 
WHERE r.Description = '' or r.Description IS NULL ;


