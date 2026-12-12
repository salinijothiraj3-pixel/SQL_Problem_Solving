SELECT status, COUNT(*) AS transaction_count, ROUND(AVG(amount), 2) AS avg_amount 
FROM payments 
GROUP BY status;
