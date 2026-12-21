CREATE TABLE customer_summary AS
SELECT
    CustomerID,
    COUNT(*) AS total_transactions,
    SUM(TransactionAmount_INR) AS total_transaction_value,
    round(AVG(TransactionAmount_INR),2) AS avg_transaction_value
FROM bank_transactions_raw
GROUP BY CustomerID;

select a.customerID, a.transactionID, a.transactionamount_inr,
b.total_transactions, b.total_transaction_value, b.avg_transaction_value
from bank_transactions_raw as a inner join customer_summary as b on
a.CustomerID = b.CustomerID order by total_transaction_value desc;
