create database retailCompanyDB;
use retailCompanyDB;


create table categories(
	category_id int PRIMARY KEY,
    category_name varchar(20)
);

create table suppliers(
	supplier_id int PRIMARY KEY,
    supplier_name varchar(20),
    contact_email varchar(255)
);

create table products(
	product_id int PRIMARY KEY,
    product_name varchar(20),
    category_id int,
    supplier_id int,
    price decimal(10,2),
    FOREIGN KEY(category_id) REFERENCES categories(category_id),
    FOREIGN KEY(supplier_id) REFERENCES suppliers(supplier_id)
);

create table inventory(
	inventory_id int PRIMARY KEY,
    product_id int,
    quantity int,
    last_updated date,
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

create table orders(
	order_id int PRIMARY KEY,
    product_id int,
    order_date date,
    quantity_ordered int,
    total_price decimal(10,2),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books'),
(4, 'Sports');

INSERT INTO suppliers (supplier_id, supplier_name, contact_email) VALUES
(1, 'samsung', 'sales@samsung.com'),
(2, 'puma', 'sales@puma.com'),
(3, 'BookWorld', 'sales@bookworld.com'),
(4, 'AllSupply', 'sales@allsupply.com');

INSERT INTO products (product_id, product_name, category_id, supplier_id, price) VALUES
(1, 'Laptop', 1, 1, 899.99),
(2, 'T-Shirt', 2, 2, 19.99),
(3, 'Novel', 3, 3, 12.99),
(4, 'Football', 4, 2, 24.99),
(5, 'Tablet', 1, 4, 299.99),
(6, 'Sweater', 2, NULL, 39.99),
(7, 'Textbook', 3, NULL, 89.99),
(8, 'Smartphone', 1, 1, 599.99);

INSERT INTO inventory (inventory_id, product_id, quantity, last_updated) VALUES
(1, 1, 25, '2024-08-15'),
(2, 2, 100, '2024-08-18'),
(3, 3, 30, '2024-08-16'),
(4, 4, 60, '2024-08-17'),
(5, 5, 20, '2024-08-14'),
(6, 6, 8, '2024-08-25'),
(7, 7, 0, '2024-08-26'),
(8, 8, 5, '2024-08-24');

INSERT INTO orders (order_id, product_id, order_date, quantity_ordered, total_price) VALUES
(1, 1, '2024-08-01', 2, 1799.98),
(2, 2, '2024-08-02', 5, 99.95),
(3, 3, '2024-08-06', 4, 51.96),
(4, 4, '2024-08-07', 3, 74.97),
(5, 5, '2024-08-09', 1, 299.99),
(6, 1, '2024-08-05', 1, 899.99), 
(7, 2, '2024-08-10', 10, 199.90),
(8, 8, '2024-08-11', 2, 1199.98); 

SELECT p.product_name,c.category_name
FROM products p
INNER JOIN categories c on c.category_id=p.category_id;

SELECT p.product_name,s.supplier_name
FROM products p
LEFT JOIN suppliers s on s.supplier_id=p.supplier_id;

SELECT s.supplier_name,p.product_name
FROM products p
RIGHT JOIN suppliers s on s.supplier_id=p.supplier_id;

(SELECT p.product_name,s.supplier_name
FROM products p
LEFT JOIN suppliers s on s.supplier_id=p.supplier_id)
UNION
(SELECT p.product_name,s.supplier_name
FROM products p
RIGHT JOIN suppliers s on s.supplier_id=p.supplier_id);

SELECT p.product_name,s.supplier_name,i.quantity
FROM products p 
JOIN suppliers s on s.supplier_id=p.supplier_id
JOIN inventory i on p.product_id=i.product_id;

SELECT p.product_name,sum(o.quantity_ordered),sum(o.total_price) as total_revenue
FROM products p
JOIN orders o on p.product_id=o.product_id
GROUP BY p.product_id
ORDER BY total_revenue DESC;

SELECT o.order_id,o.order_date,p.product_name,c.category_name,s.supplier_name,o.quantity_ordered,o.total_price
FROM products p
JOIN orders o on p.product_id=o.product_id
JOIN categories c on p.category_id=c.category_id
JOIN suppliers s on p.supplier_id=s.supplier_id;

SELECT p.product_name,s.supplier_name,i.quantity
FROM products p 
JOIN suppliers s on p.supplier_id=s.supplier_id
JOIN inventory i on p.product_id=i.product_id
WHERE i.quantity<10;

SELECT s.supplier_name,COUNT(DISTINCT p.category_id)
FROM suppliers s 
JOIN products p on p.supplier_id=s.supplier_id
GROUP BY s.supplier_name
HAVING COUNT(DISTINCT p.category_id)>1;

SELECT p.product_name
FROM orders o
RIGHT JOIN products p on o.product_id=p.product_id
WHERE o.product_id IS NULL;

SELECT c.category_name,SUM(o.total_price) as total_sales
FROM products p
JOIN categories c on p.category_id=c.category_id
JOIN orders o on o.product_id=p.product_id
GROUP BY c.category_name
ORDER BY total_sales DESC
LIMIT 1;