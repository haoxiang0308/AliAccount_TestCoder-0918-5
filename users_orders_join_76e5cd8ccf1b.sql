-- SQL query to join users and orders tables
-- This query assumes that the orders table has a user_id foreign key referencing the users table

SELECT 
    u.id AS user_id,
    u.name AS user_name,
    u.email AS user_email,
    o.id AS order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
ORDER BY u.id, o.order_date DESC;
