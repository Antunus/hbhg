CREATE TABLE IF NOT EXISTS PRODUCT(
    PRO_ID TEXT PRIMARY KEY,
    PRO_NAME TEXT,
    PRO_PRICE TEXT,
    PRO_COM TEXT
);

INSERT INTO PRODUCT (PRO_ID, PRO_NAME, PRO_PRICE, PRO_COM) 
VALUES
    ('P001', 'Laptop', '1200', 'Electronics'),
    ('P002', 'Smartphone', '800', 'Electronics'),
    ('P003', 'Desk Chair', '150', 'Furniture'),
    ('P004', 'Notebook', '5', 'Stationery'),
    ('P005', 'Pen', '2', 'Stationery'),
    ('P006', 'Headphones', '100', 'Electronics'),
    ('P007', 'Monitor', '300', 'Electronics'),
    ('P008', 'Office Desk', '250', 'Furniture'),
    ('P009', 'Backpack', '60', 'Accessories'),
    ('P010', 'Mouse', '25', 'Electronics');
SELECT  pro_name, pro_price  FROM PRODUCT WHERE pro_price = (SELECT MAX(CAST(pro_price AS INTEGER)) FROM PRODUCT);
SELECT  pro_name, pro_price  FROM PRODUCT WHERE pro_price = (SELECT MIN(CAST(pro_price AS INTEGER)) FROM PRODUCT);

