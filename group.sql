SELECT currency, SUM(amount) AS total_revenue 
FROM payments 
WHERE status = 'success' 
GROUP BY currency;
