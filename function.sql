SELECT DISTINCT p1.user_id, p1.amount, DATE(p1.created_at) AS transaction_date
FROM payments p1
JOIN payments p2 
  ON p1.user_id = p2.user_id 
  AND DATE(p1.created_at) = DATE(p2.created_at)
WHERE p1.status = 'failed' 
  AND p2.status = 'success' 
  AND p1.created_at < p2.created_at;
