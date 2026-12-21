select transactionID, transactionAmount_INR, 
case
when transactionAmount_INR < 5000
then "Low"
when transactionAmount_INR <= 10000
then "Medium"
else "High"
End as transaction_category
from bank_transactions_raw;

select case
when transactionAmount_INR < 5000
then "Low"
when transactionAmount_INR <= 10000
then "Medium"
else "High"
End as transaction_category,
count(*) as Total_transaction
from bank_transactions_raw
group by transaction_category;

select customerID, custaccountbalance from
bank_transactions_raw where CustAccountBalance = 0;

select customerID, custaccountbalance,
case
when custaccountbalance = 0 
then "Unknown"
when custaccountbalance < 5000
then "Low"
when custaccountbalance <= 10000
then "Medium"
else "high"
end as AccountBalance_category
 from bank_transactions_raw;

select custlocation,
count(case when custgender = "M" then 1 End) as male_count,
count(case when custgender = "F" then 1 End) as Female_count
from bank_transactions_raw group by custlocation;