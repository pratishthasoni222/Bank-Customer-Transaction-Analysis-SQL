select transactionID, transactionAmount_INR from bank_transactions_raw
where TransactionAmount_INR > (select avg(TransactionAmount_INR) from bank_transactions_raw);

select a.customerID, a.custlocation, a.custaccountbalance
from bank_transactions_raw as a where a.CustAccountBalance = 
(select max(b.custaccountbalance) from bank_transactions_raw as b
where a.CustLocation = b.CustLocation);

SELECT b.CustomerID,
       b.CustLocation,
       b.TransactionAmount_INR
FROM bank_transactions_raw b
WHERE b.TransactionAmount_INR =
      (SELECT MAX(x.TransactionAmount_INR)
       FROM bank_transactions_raw x
       WHERE x.CustLocation = b.CustLocation);

select max(transactionamount_INR) from bank_transactions_raw
where TransactionAmount_INR < (select max(TransactionAmount_INR) from bank_transactions_raw);

SELECT b.CustomerID,
       b.CustLocation,
       b.TransactionAmount_INR
FROM bank_transactions_raw b
join
      (SELECT custlocation, AVG(TransactionAmount_INR) as avg_amount
       FROM bank_transactions_raw group by custlocation ) 
       a on b.custlocation = a.custlocation
       where b.transactionamount_INR > a.avg_amount ;
       