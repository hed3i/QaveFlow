-- Drinks issued at shop 1 during the current day.
SELECT d.name, SUM(i.quantity) AS sold
FROM customer_order o
JOIN order_item i ON i.order_id = o.id
JOIN drink d ON d.id = i.drink_id
WHERE o.shop_id = 1 AND o.status = 'issued'
  AND o.issued_at >= date_trunc('day', now())
  AND o.issued_at < date_trunc('day', now()) + interval '1 day'
GROUP BY d.id, d.name ORDER BY sold DESC;
-- Baristas at shop 1.
SELECT name FROM employee WHERE shop_id = 1 AND position = 'barista' ORDER BY name;
