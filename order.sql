SELECT * 
FROM payments 
WHERE gateway IN ('stripe', 'adyen') 
ORDER BY created_at DESC;
