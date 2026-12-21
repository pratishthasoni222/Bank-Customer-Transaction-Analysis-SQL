create database Bank_Analysis;
USE bank_analysis;
select * from bank_transactions_raw;  

CREATE TABLE bank_transactions_raw (
    TransactionID VARCHAR(50),
    CustomerID VARCHAR(50),
    CustomerDOB VARCHAR(50),
    CustGender VARCHAR(20),
    CustLocation VARCHAR(150),
    CustAccountBalance VARCHAR(50),
    TransactionDate VARCHAR(50),
    TransactionTime VARCHAR(50),
    TransactionAmount_INR VARCHAR(50)
);




       

