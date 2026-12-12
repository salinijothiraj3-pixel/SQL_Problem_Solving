create database salini;
use salini;

CREATE TABLE payments (
    payment_id VARCHAR(50) PRIMARY KEY,
    user_id VARCHAR(50),
    amount DECIMAL(10, 2),
    currency VARCHAR(3),
    status VARCHAR(20),
    gateway VARCHAR(50),
    created_at TIMESTAMP
);

INSERT INTO payments (payment_id, user_id, amount, currency, status, gateway, created_at) VALUES
('pay_001', 'usr_99', 49.99, 'USD', 'success', 'stripe', '2026-06-01 09:15:00'),
('pay_002', 'usr_88', 120.00, 'EUR', 'success', 'paypal', '2026-06-01 10:30:22'),
('pay_003', 'usr_77', 15.00, 'USD', 'failed', 'stripe', '2026-06-02 14:22:11'),
('pay_004', 'usr_99', 49.99, 'USD', 'success', 'stripe', '2026-06-02 14:24:00'), 
('pay_005', 'usr_66', 250.00, 'GBP', 'pending', 'adyen', '2026-06-03 11:05:45'),
('pay_006', 'usr_55', 9.99, 'USD', 'success', 'stripe', '2026-06-04 18:45:30'),
('pay_007', 'usr_88', 75.50, 'EUR', 'success', 'adyen', '2026-06-05 08:12:19'),
('pay_008', 'usr_44', 199.00, 'USD', 'failed', 'paypal', '2026-06-05 21:30:00'),
('pay_009', 'usr_44', 199.00, 'USD', 'success', 'stripe', '2026-06-05 21:32:15'),
('pay_010', 'usr_33', 35.00, 'CAD', 'success', 'paypal', '2026-06-06 13:10:00');


select * from payments;
SET SQL_SAFE_UPDATES = 0;
update payments 
set status = 'paid'  
where status = 'success';

select * from payments;

select count(*) from payments where amount > 100;
select group_concat(currency) from payment;
select count(*) as total_no from payments group by amount limit 3;

select count(*) from payments