
-- Update the file path below according to your system.

-- creating table for the dataset

CREATE Table raw_retail(
    InvoiceNo INT,
    StockCode VARCHAR(25),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL,
    CusromerID INT,
    Country VARCHAR(255)
);

-- loading data in the table

LOAD DATA local INFILE 'C:/Users/Asus/Downloads/tata retail DB.csv'
INTO table raw_retail
CHARACTER SET latin1
FIELDS TERMINATED by ',' ENCLOSED by '"'
IGNORE 1 LINES;

-- putting index on StockCode
ALTER Table raw_retail ADD INDEX idx_stockcode (StockCode(20));