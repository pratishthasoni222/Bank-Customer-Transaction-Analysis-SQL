select transactionID, transactionamount_inr as amount, 
lag(transactionamount_inr) over(order by str_to_date(transactionDate, '%d/%m/%y'),
transactionID) as previous_amount from bank_transactions_raw limit 100;

select transactionID, transactionamount_inr as amount,
lead(transactionamount_inr) over(order by str_to_date(transactiondate, '%d/%m/%y'),
transactionID) as next_amount from bank_transactions_raw limit 100;
