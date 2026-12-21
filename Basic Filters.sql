select count(*) from bank_transactions_raw;
select * from bank_transactions_raw limit 10;

select transactionID, count(*) as Duplicate_count
from bank_transactions_raw group by TransactionID
having count(*) > 1;

select transactionID, CustomerID, TransactionAmount_INR 
from bank_transactions_raw;

select count(distinct customerID) as Unique_customers from bank_transactions_raw;

select distinct custLocation from bank_transactions_raw;

select customerID, custgender from bank_transactions_raw
where CustGender = "F";

select TransactionID, customerID, transactionAmount_INR 
from bank_transactions_raw order by TransactionAmount_INR desc
limit 10;

select transactionID, customerID, transactionAmount_INR
from bank_transactions_raw where TransactionAmount_INR > 10000;

select * from bank_transactions_raw 
where TransactionAmount_INR between 1000 and 5000;

select * from bank_transactions_raw
where CustLocation = "Mumbai";

select distinct custLocation from bank_transactions_raw
where CustLocation like "M%";

select * from bank_transactions_raw
where TransactionAmount_INR in (500, 1000, 2000) order by 
TransactionID desc;

select * from bank_transactions_raw
where CustGender = 'M' and CustLocation in ("Mumbai", "New Delhi");

