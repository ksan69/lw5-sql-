-- Уровень 1 — Базовые SELECT

SELECT * FROM users WHERE city = 'Moscow';

SELECT name, age FROM users WHERE age > 25;

SELECT DISTINCT city FROM users;


-- Уровень 2 — JOIN

SELECT u.name, SUM(o.total) AS total_orders_sum
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.name;

SELECT DISTINCT u.name
FROM users u
JOIN orders o ON u.id = o.user_id;

SELECT u.name, o.total, o.created_at
FROM users u
JOIN orders o ON u.id = o.user_id;


-- Уровень 3 — GROUP BY и агрегаты

SELECT u.name, COUNT(o.id) AS total_orders
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.name;

SELECT u.name, SUM(o.total) AS total_spent
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.name;

SELECT MAX(total) AS max_order_amount FROM orders;


-- Уровень 4 — Сложные запросы

SELECT u.name, SUM(o.total) AS total_spent
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.name
ORDER BY total_spent DESC
LIMIT 3;

SELECT u.name, AVG(o.total) AS average_order_amount
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.name;

SELECT u.name
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE o.id IS NULL;


-- Уровень 5 — Подзапросы

SELECT u.name
FROM users u
WHERE u.id IN (
    SELECT user_id
    FROM orders
    GROUP BY user_id
    HAVING SUM(total) > 1000
);

SELECT u.name, o.total AS most_expensive_order_total
FROM users u
JOIN orders o ON u.id = o.user_id
WHERE o.total = (SELECT MAX(total) FROM orders);

SELECT u.name
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.name
HAVING COUNT(o.id) > (SELECT AVG(order_count) FROM (SELECT COUNT(id) AS order_count FROM orders GROUP BY user_id) AS user_order_counts);