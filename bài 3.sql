create table customers(
    customer_id serial primary key ,
    customer_name varchar(100),
    city varchar(20)
);
insert into customers (customer_name, city)
values ('nguyễn văn a','hà nội'),
       ('trần thi b','đà nẵng'),
       ('lê vãn c','hồ chí minh'),
       ('phạm thị d','hà nội');
create table orders(
    order_id int primary key ,
    customer_id int,
    foreign key (customer_id) references customers(customer_id),
    order_date date,
    total_price numeric(10,2)
);
insert into orders (order_id,customer_id, order_date, total_price)
values (101,1,'2024-12-20',3000),
       (102,2,'2025-01-05',1500),
       (103,1,'2025-02-10',2500),
       (104,3,'2025-02-15',4000),
       (105,4,'2025-03-01',800);
create table order_items(
    item_id serial primary key ,
    order_id int,
    foreign key (order_id) references orders(order_id),
    product_id int,
    quantity int,
    price numeric(10,2)
);
insert into order_items (order_id, product_id, quantity, price)
values (101,1,2,1500),
       (102,2,1,1500),
       (103,3,5,500),
       (104,2,4,1000);
--1
SELECT customer_id, customer_name, city
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);
--2
SELECT order_id, customer_id, order_date, total_price
FROM orders
WHERE total_price = (
    SELECT total_price
    FROM orders
    ORDER BY total_price DESC
    LIMIT 1
);
--2.1
SELECT order_id, customer_id, order_date, total_price
FROM orders
WHERE total_price > (SELECT AVG(total_price) FROM orders);
--3
SELECT customer_name
FROM customers
WHERE city = (
    SELECT city
    FROM customers
    WHERE customer_name = 'nguyễn văn a'
);
