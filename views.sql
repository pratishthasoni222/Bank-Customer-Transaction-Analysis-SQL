-- Project: Bank Customer Transaction Analysis
-- Purpose: Location-wise transaction summary
-- Database: bank_analysis



'CREATE VIEW `location_summary` AS
 select `bank_transactions_raw`.`CustLocation` AS
  `custlocation`,count(0) AS
   `Transaction_count`,sum(`bank_transactions_raw`.`TransactionAmount_INR`) AS `total_amount`,
   round(avg(`bank_transactions_raw`.`TransactionAmount_INR`),2) AS `avg_amount` 
   from `bank_transactions_raw` 
   group by `bank_transactions_raw`.`CustLocation`'

