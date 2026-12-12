SELECT user_id, COUNT(*) AS success_count 
FROM payments 
WHERE status = 'success' 
GROUP BY user_id 
HAVING COUNT(*) > 1;
