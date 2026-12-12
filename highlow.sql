SELECT gateway, COUNT(*) AS total_transactions 
FROM payments 
GROUP BY gateway 
ORDER BY total_transactions DESC;
