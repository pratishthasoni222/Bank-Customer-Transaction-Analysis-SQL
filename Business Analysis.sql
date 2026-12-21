select customerID, count(transactionamount_inr) as transaction_count, 
sum(transactionamount_Inr) as Total_amount from
bank_transactions_raw group by CustomerID 
order by total_amount desc limit 10;

select customerID, count(*) as Transaction_count
from bank_transactions_raw group by customerID
having transaction_count >= 2 order by transaction_count desc;

select custlocation, count(*) as transaction_count, sum(transactionamount_inr) as Total_transaction
from bank_transactions_raw group by custlocation order by total_transaction desc limit 5;

select custlocation, sum(transactionamount_inr) as total_amount,
concat(round(sum(transactionamount_inr) / (select sum(transactionamount_inr) 
from bank_transactions_raw) * 100, 2), "%") as percentage_contribution 
from bank_transactions_raw
group by custlocation order by percentage_contribution desc;

select custgender, count(customerID) as total_count from bank_transactions_raw
group by custgender order by total_count desc;

select customerID, sum(CustAccountBalance) as Total_amount 
from bank_transactions_raw group by customerID having Total_amount > 10000000
order by total_amount desc;

select  custgender, round(avg(transactionamount_INR),0)
from bank_transactions_raw where custgender in ("M", "F") group by custgender  ;


-- testing triggers
insert into bank_transactions_raw values("123466", "C12457", "23456", "M", "mumbai",
44000.00, "54567", "1043", -123.98);  





