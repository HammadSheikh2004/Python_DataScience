-- Active: 1780730298116@@127.0.0.1@5432@sql_practice@public
CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);
INSERT INTO customers VALUES
(1,'Ali'),
(2,'Ahmed'),
(3,'Sara'),
(4,'Usman'),
(5,'Fatima')

CREATE TABLE customer_ledger(
    ledger_id INT PRIMARY KEY,
    customer_id INT,
    voucher_date DATE,
    debit DECIMAL(10,2),
    credit DECIMAL(10,2)
);

INSERT INTO customer_ledger VALUES
(1,1,'2026-01-01',10000,0),
(2,1,'2026-01-10',0,3000),

(3,2,'2026-02-01',15000,0),
(4,2,'2026-02-15',0,5000),

(5,3,'2026-03-01',8000,0),
(6,3,'2026-03-20',0,2000),

(7,4,'2026-04-01',12000,0),
(8,4,'2026-04-10',0,7000),

(9,5,'2026-05-01',9000,0),
(10,5,'2026-05-15',0,1000);

CREATE TABLE customer_invoices(
    invoice_id INT PRIMARY KEY,
    customer_id INT,
    invoice_date DATE,
    due_amount DECIMAL(10,2)
);
INSERT INTO customer_invoices VALUES
(1,1,'2026-05-20',5000),
(2,2,'2026-04-10',8000),
(3,3,'2026-03-01',6000),
(4,4,'2026-01-15',7000),
(5,5,'2026-06-01',3000);


CREATE TABLE sales(
    sale_id INT PRIMARY KEY,
    customer_id INT,
    sale_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO sales VALUES
(101,1,'2025-01-01',5000),
(102,1,'2025-01-05',7000),
(103,2,'2025-01-10',4000),
(104,3,'2025-01-15',9000),
(105,4,'2025-01-20',2000),
(106, 1, CURRENT_DATE, 3000),
(107, 5, '2026-12-25', 3000);


CREATE TABLE products(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100)
);

CREATE TABLE sale_items(
    sale_item_id INT PRIMARY KEY,
    product_id INT,
    quantity INT
);

INSERT INTO products (product_id, product_name) VALUES
(1, 'Laptop'),
(2, 'Mobile Phone'),
(3, 'Keyboard'),
(4, 'Mouse'),
(5, 'Monitor'),
(6, 'Printer'),
(7, 'Headphones'),
(8, 'USB Cable'),
(9, 'Webcam'),
(10, 'External Hard Drive');

INSERT INTO sale_items (sale_item_id, product_id, quantity) VALUES
(101, 1, 2),   
(102, 2, 5),   
(103, 3, 10),  
(104, 4, 7),   
(105, 2, 3),   
(106, 5, 4),   
(107, 6, 1),   
(108, 7, 6),   
(109, 8, 15),  
(110, 1, 1),   
(111, 3, 5),   
(112, 9, 2);   

CREATE TABLE purchase_items(
    purchase_id INT,
    product_id INT,
    qty INT
);

CREATE TABLE purchase_sale_items(
    sale_id INT,
    product_id INT,
    qty INT
);

INSERT INTO purchase_items (purchase_id, product_id, qty) VALUES
(1001, 1, 50),   
(1002, 2, 100),  
(1003, 3, 80),   
(1004, 4, 60),   
(1005, 5, 40),   
(1006, 1, 20),   
(1007, 2, 50),   
(1008, 3, 30);   

INSERT INTO purchase_sale_items (sale_id, product_id, qty) VALUES
(2001, 1, 15),   
(2002, 2, 40),   
(2003, 3, 25),   
(2004, 4, 10),   
(2005, 5, 5),    
(2006, 1, 10),   
(2007, 2, 20),   
(2008, 3, 15),   
(2009, 4, 5);    


-- Top 3 Customer
SELECT c.customer_id, c.customer_name, SUM(s.total_amount) as total_sales from customers c 
INNER join sales s on c.customer_id = s.customer_id GROUP BY c.customer_id, c.customer_name 
ORDER BY total_sales DESC LIMIT 3;

-- Top selling products
SELECT p.product_id, p.product_name, SUM(si.quantity) as total_sold from 
products p INNER join sale_items si on p.product_id = si.product_id 
GROUP BY p.product_id, p.product_name ORDER BY total_sold desc;

-- Unsold products
select p.product_id, p.product_name from products p left join sale_items si on p.product_id = si.product_id 
where si.product_id is null;

-- Count
select p.product_id, p.product_name, COUNT(si.sale_item_id) as total_sales 
from products p left join sale_items si on p.product_id = si.product_id 
GROUP BY p.product_id, p.product_name HAVING COUNT(si.sale_item_id) = 0;

-- Current Stock
select p.product_id, 
COALESCE(p.total_purchase, 0) as total_purchase,
COALESCE(s.total_sales, 0) as total_sales,
Coalesce(p.total_purchase, 0) - Coalesce(s.total_sales, 0) as current_stock
from (
    select product_id, sum(qty) as total_purchase from purchase_items GROUP BY product_id
) p
LEFT join (
    select product_id, sum(qty) as total_sales FROM purchase_sale_items GROUP BY product_id
) s
on p.product_id = s.product_id

-- Highest selling products based on quantity sold
select p.product_id, p.product_name, sum(si.quantity) as total_sold FROM products p INNER JOIN sale_items si 
on p.product_id = si.product_id GROUP BY p.product_id, p.product_name ORDER BY total_sold DESC LIMIT 1  

-- Customer wise outsatnding balance
select c.customer_id, c.customer_name, 
SUM(cl.debit) as customer_debit, 
SUM(cl.credit) as customer_credit,
SUM(cl.debit) - SUM(cl.credit) as total_balance
from customers c 
inner join customer_ledger cl on c.customer_id = cl.customer_id GROUP BY c.customer_id, c.customer_name

-- Customer having outstanding balance
select c.customer_id, c.customer_name, 
SUM(cl.debit) as customer_debit, 
SUM(cl.credit) as customer_credit,
SUM(cl.debit) - SUM(cl.credit) as total_balance
from customers c 
inner join customer_ledger cl on c.customer_id = cl.customer_id GROUP BY c.customer_id, c.customer_name
HAVING SUM(cl.debit) - SUM(cl.credit) > 0

-- Aging Reports
select ci.invoice_id, ci.customer_id, ci.due_amount, c.customer_name, CURRENT_DATE - invoice_date as days_outstanding,
    CASE 
        WHEN CURRENT_DATE - invoice_date <= 30 THEN '0-30 days'
        WHEN CURRENT_DATE - invoice_date <= 60 THEN '31-60 days'  
        WHEN CURRENT_DATE - invoice_date <= 90 THEN '61-90 days'  
        ELSE  '90+ days'
    END as aging_buckets
from customer_invoices ci INNER join customers c on c.customer_id = ci.customer_id 

-- Net outstanding balance
SELECT 
    ci.invoice_id,
    ci.customer_id,
    c.customer_name,
    ci.due_amount,
    COALESCE(SUM(cl.credit),0) AS total_paid,
    ci.due_amount - COALESCE(SUM(cl.credit),0) AS net_due
FROM customer_invoices ci
JOIN customers c 
    ON c.customer_id = ci.customer_id
LEFT JOIN customer_ledger cl 
    ON cl.customer_id = ci.customer_id
GROUP BY 
    ci.invoice_id,
    ci.customer_id,
    ci.due_amount,
    c.customer_name;

-- Customers with no purchases in last 6 months
SELECT c.customer_id, c.customer_name from customers c
where not EXISTS (SELECT CURRENT_DATE FROM sales s where s.customer_id = c.customer_id 
and s.sale_date >= CURRENT_DATE - INTERVAL '6 months')

select c.customer_id, c.customer_name, count(s.sale_id) as total_purchase 
from customers c INNER join sales s on c.customer_id = s.customer_id 
GROUP BY c.customer_id, c.customer_name having count(s.sale_id) > 2 
