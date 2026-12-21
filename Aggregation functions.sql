select custLocation, round(sum(transactionAmount_INR),2) as total_amount
from  bank_transactions_raw where CustLocation = "Mumbai";

select custLocation, count(transactionID) as Total_ID 
from bank_transactions_raw group by CustLocation order by total_ID desc;

select max(transactionAmount_INR) from bank_transactions_raw;

select * from bank_transactions_raw order by CustAccountBalance desc limit 1;

select custgender, round(sum(custAccountbalance),2) as Total_balance
from bank_transactions_raw where CustGender in ('M', 'F') group by CustGender;

select custlocation, round(avg(transactionamount_inr),2)  as avg_amount
from bank_transactions_raw group by custlocation order by avg_amount desc;

select customerID, transactionID, CustAccountBalance, TransactionAmount_INR from bank_transactions_raw
where CustAccountBalance = 0 ;

select custlocation, round(avg(transactionAmount_INR)) as avg_amount from
bank_transactions_raw where TransactionAmount_INR > 2000 group by custlocation;

select custlocation, count(*) as Total_transaction,
round(avg(custaccountbalance),2) as avg_balance from bank_transactions_raw
group by custlocation having total_transaction > 500
and avg_balance > 50000;

select custlocation, count(custlocation) as counting from 
bank_transactions_raw group by custlocation order by counting desc ;

select customerID, custlocation,
transactionamount_inr,  transactionamount_inr - avg(transactionamount_inr)
over(partition by custlocation) as diff from bank_transactions_raw order by transactionamount_inr desc;

SELECT CustomerID,
       CustGender,
       TransactionAmount_INR,
       AVG(TransactionAmount_INR) OVER (
           PARTITION BY CustGender
       ) AS gender_avg_amount
FROM bank_transactions_raw
WHERE CustGender IN ('M', 'F');

