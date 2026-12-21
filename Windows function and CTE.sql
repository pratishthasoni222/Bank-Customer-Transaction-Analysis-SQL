with location_summary as(
select custlocation, round(avg(transactionamount_inr),2) as avg_amount
from bank_transactions_raw group by custlocation)
select * from location_summary order by avg_amount desc;

with location_avg as (
select custlocation, round(avg(transactionamount_inr),2) as avg_amount
from bank_transactions_raw group by custlocation)
select a.customerID, a.custlocation, a.transactionamount_inr, b.avg_amount
from bank_transactions_raw as a join location_avg as b
on a.CustLocation = b.CustLocation
where a.TransactionAmount_INR > b.avg_amount;


SELECT
    TransactionAmount_INR,
    CONCAT('[', Transactionamount_INR, ']') AS Transaction_check,
    LENGTH(TransactionAmount_INR) AS value_length,
    HEX(Transactionamount_INR) AS actual_value
FROM bank_transactions_raw
WHERE TransactionAmount_INR IS NOT NULL
  AND TRIM(transactionamount_inr) NOT REGEXP '^[+-]?[0-9]+([.][0-9]+)?$'
LIMIT 700;


UPDATE bank_transactions_raw
SET Transactionamount_INR = NULL
WHERE TRIM(Transactionamount_INR) = '';

SELECT COUNT(*) AS remaining_blank_values
FROM bank_transactions_raw
WHERE CustAccountBalance IS NOT NULL
AND TRIM(CustAccountBalance) = '';
	
desc bank_transactions_raw;
ALTER TABLE bank_transactions_raw
MODIFY COLUMN TransactionAmount_INR DECIMAL(15,2);

with customer_balance as (
select customerID, sum(transactionamount_inr) as Total_transaction
from bank_transactions_raw group by customerID)
select
customerID,  total_transaction,
rank() over(order by Total_transaction desc) as trans_rank
from customer_balance order by total_transaction desc;


with customer_balance as (
select customerID, max(CustAccountBalance) as highest_balance
from bank_transactions_raw group by customerID)
select
customerID,  highest_balance,
dense_rank() over(order by highest_balance desc) as trans_rank
from customer_balance order by highest_balance desc;

with ranked_transaction as(
select customerID, custlocation, transactionamount_INR,
dense_rank() over(partition by custlocation order by transactionamount_INR desc) as Rnk
from bank_transactions_raw)
select * from ranked_transaction where
rnk <= 3;

select customerID, custlocation, transactionAmount_inr,
row_number() over(partition by custlocation order by transactionamount_inr desc)
from bank_transactions_raw;

with dated_transaction as (
select transactionID, STR_TO_DATe(transactiondate, '%d/%m/%Y') as Txn_date,
transactionamount_INR as amount from bank_transactions_raw)
select transactionID, txn_date, amount,
sum(amount) over(order by txn_date, transactionID rows between unbounded preceding
and current row) as Runnig_total from dated_transaction;

select date_format(str_to_date(transactionDate, '%d/%m/%y'),
'%y-%m') as transaction_month, count(*) as Total_transactions,
sum(transactionamount_inr) as total_amount
from bank_transactions_raw group by transaction_month order by transaction_month;









