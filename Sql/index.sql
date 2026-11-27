-- Active: 1780730298116@@127.0.0.1@5432@sql_practice@public
CREATE DATABASE Sql_practice;

DROP TABLE financial_transaction;

CREATE TABLE financial_transaction (
    Transaction_ID VARCHAR(20),
    Transaction_Date VARCHAR(20),
    Customer_ID VARCHAR(20),
    Product_Name VARCHAR(150),
    Quantity DECIMAL(10,2),
    Price VARCHAR(50),
    Payment_Method VARCHAR(50),
    Transaction_Status VARCHAR(50)
);

SELECT * FROM financial_transaction;

SELECT * FROM financial_transaction LIMIT 5;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'financial_transaction';

TRUNCATE TABLE financial_transaction;

copy financial_transaction FROM 'C:/Users/muhammad hammad/Music/financial_transaction.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',');

SELECT * FROM financial_transaction LIMIT 5;

select count(transaction_id) from financial_transaction WHERE transaction_id is not null;

SELECT COUNT(*)
FROM financial_transaction
WHERE transaction_id IS not NULL;

SELECT * FROM financial_transaction

select substring(transaction_id from 2) from financial_transaction

update financial_transaction SET 
transaction_id = substring(transaction_id from 2) where transaction_id is not null;

select * from financial_transaction

ALTER TABLE financial_transaction
ALTER COLUMN transaction_id TYPE int
USING transaction_id::int;