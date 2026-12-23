INSERT INTO coffee_shop(name) VALUES ('Точка 1'), ('Точка 2'), ('Точка 3');
INSERT INTO employee(shop_id,name,position) VALUES
  (1,'Анна','barista'), (1,'Иван','barista'), (1,'Мария','manager');
INSERT INTO drink(name,price) VALUES ('Капучино',220),('Латте',240),('Эспрессо',150);
INSERT INTO ingredient(name,unit) VALUES ('Зерно','г'),('Молоко','мл');
INSERT INTO recipe VALUES (1,1,18),(1,2,150),(2,1,18),(2,2,220),(3,1,18);
INSERT INTO stock VALUES (1,1,1500,300),(1,2,4000,1000);
INSERT INTO customer_order(shop_id,barista_id,channel,status,issued_at)
VALUES (1,1,'pwa','issued',now());
INSERT INTO order_item(order_id,drink_id,quantity,unit_price) VALUES (1,1,2,220),(1,2,1,240);
