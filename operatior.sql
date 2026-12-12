SELECT payment_id, user_id, amount 
FROM payments 
WHERE currency = 'USD' AND amount > 50.00;
