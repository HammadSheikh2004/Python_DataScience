create table students(
	student_id Serial primary key,
	student_name varchar(50) not null,
	branch varchar(30) not null
)

create table exam_score(
	exam_score_id serial primary key,
	student_id int not null references students(student_id),
	subject varchar(50) not null,
	score int not null check(score between 0 and 100),
	exam_month date
)

create table project_marks(
	project_id serial primary key,
	student_id int not null references students(student_id),
	title varchar(50) not null,
	marks int not null check(marks between 0 and 100)
)

INSERT INTO students (student_name, branch) VALUES
('Ali Khan', 'Computer Science'),
('Sara Ahmed', 'Software Engineering'),
('Usman Tariq', 'Information Technology'),
('Ayesha Noor', 'Computer Science'),
('Hamza Ali', 'Software Engineering'),
('Fatima Hassan', 'Information Technology'),
('Bilal Sheikh', 'Computer Science'),
('Zain Ahmed', 'Software Engineering'),
('Hira Malik', 'Information Technology'),
('Ahmed Raza', 'Computer Science')

INSERT INTO exam_score (student_id, subject, score, exam_month) VALUES
(1, 'Database', 88, '2025-01-15'),
(1, 'Pragramming', 88, '2025-01-16'),
(2, 'Programming', 91, '2025-01-15'),
(3, 'Networking', 76, '2025-02-15'),
(4, 'Database', 84, '2025-02-15'),
(5, 'Programming', 95, '2025-03-15'),
(6, 'Networking', 69, '2025-03-15'),
(7, 'Database', 80, '2025-04-15'),
(8, 'Programming', 87, '2025-04-15'),
(9, 'Networking', 73, '2025-05-15'),
(10, 'Database', 90, '2025-05-15')

INSERT INTO project_marks (student_id, title, marks) VALUES
(1, 'Library Management System', 92),
(2, 'Hospital Management System', 89),
(3, 'Online Shopping System', 78),
(4, 'Student Portal', 85),
(5, 'Inventory Management', 96),
(6, 'Bank Management System', 70),
(7, 'Hotel Booking System', 82),
(8, 'E-Learning Platform', 88),
(9, 'Attendance System', 75),
(10, 'POS Management System', 94)

CREATE TABLE "purchase_items" (
    "purchase_id" INT,
    "product_id" INT,
    "qty" INT,
    "purchase_price" DECIMAL(10, 2), 
    "purchase_date" DATE             
);

INSERT INTO "purchase_items" ("purchase_id", "product_id", "qty", "purchase_price", "purchase_date") VALUES
(1001, 1, 50, 120000.00, '2026-01-10'), 
(1002, 2, 100, 45000.00, '2026-01-11'), 
(1003, 3, 80, 2500.00, '2026-01-12'),   
(1004, 4, 60, 1200.00, '2026-01-13'),   
(1005, 5, 40, 25000.00, '2026-01-14'),  
(1006, 1, 20, 118000.00, '2026-02-01'), 
(1007, 2, 50, 46000.00, '2026-02-02'),  
(1008, 3, 30, 2600.00, '2026-02-03');   



select s.student_id, s.student_name, s.branch, es.subject, es.score, es.exam_month 
from "students" s inner join exam_score es on s.student_id = es.student_id where es.score > 
(select avg(score) as average_score from "exam_score");


select * from "project_marks"
select * from "exam_score"

select s.student_id, s.student_name, s.branch 
from "students" s where s.student_id in 
(select es.student_id from "exam_score" es where es.score >= 90)
and s.student_id in (select pm.student_id from "project_marks" pm where pm.marks >= 80)

-- ! Requirement
-- We need to have total score student has earned and numbers of exmas attempted 
-- We need to have student's name and branch in the result

select * from(
	select student_id, sum(score) as total_score, 
	count(*) as number_of_attempts from "exam_score" group by student_id
) as total_stats inner join "students" s on s.student_id = total_stats.student_id 
order by total_stats.total_score desc

-- ! Requirement
-- ? For each project get studnet's name, branch, project marks, 
-- ? and their averge score on the same row;
select s.student_id, s.student_name, s.branch, pm.marks as project_marks, exam_avg.avg_score
from "students" s inner join "project_marks" pm on s.student_id = pm.student_id 
inner join 
(select student_id, avg(score) as avg_score from "exam_score" group by student_id order by student_id desc)
as exam_avg on exam_avg.student_id = pm.student_id

-- Requirement
-- Ther is a need of report where we have a lists of exams attempt
-- which have a above average (score > average class score)
-- Also include a name of the student in the report

create table higher_scorers_report(
	higher_scorers_id serial primary key,
	student_id int not null,
	student_name varchar(50) not null,
	subject varchar(30) not null,
	score int not null,
	archived_at TIMESTAMP default CURRENT_TIMESTAMP
)

insert into higher_scorers_report 
(student_id, student_name, subject, score)
select s.student_id, s.student_name, es.subject, es.score  
from "exam_score" es inner join "students" s on
es.student_id = s.student_id where es.score > (select avg(score) from "exam_score")

select * from higher_scorers_report

--1. Customers who have not purchase

select * from "customers" c where not exists 
(select customer_id from "sales" s where c.customer_id = s.customer_id)

--2. Products jo kabhi sell nahi huay.
select * from "products" p where not exists 
(select product_id from "sale_items" si where p.product_id = si.product_id)

--3. Products jo purchase huay lekin kabhi sale nahi huay.
select * from "products" p where exists 
(select product_id from "purchase_items" pi where p.product_id = pi.product_id) 
and not exists 
(select product_id from "sale_items" si where si.product_id = p.product_id) 

--4. Wo customers jin ka total purchase amount sab customers ki average purchase se zyada hai.
SELECT customer_id, SUM(total_amount) AS customer_total
FROM "sales"
GROUP BY customer_id
having SUM(total_amount) > (
    SELECT AVG(total_amount) 
    FROM "sales"
);

--5. Highest sale amount wali invoice.
SELECT sale_id, total_amount
FROM "sales"
WHERE total_amount = (
    SELECT MAX(total_amount) 
    FROM "sales"
);

--6. Har customer ki latest sale.
select s.sale_id, s.customer_id, s.sale_date, s.total_amount from "sales" s 
inner join (
	select customer_id, max(sale_date) as max_date from "sales" group by customer_id  
) latest on s.customer_id = latest.customer_id and s.sale_date = latest.max_date 

--7. Har product ki latest purchase price.
WITH RankedPurchases AS (
    SELECT 
        product_id,
        purchase_id,
        purchase_date,
        purchase_price, 
        ROW_NUMBER() OVER(PARTITION BY product_id ORDER BY purchase_date DESC, purchase_id DESC) as rn
    FROM "purchase_items" 
)
SELECT product_id, purchase_id, purchase_date, purchase_price
FROM RankedPurchases
WHERE rn = 1;

--8. Sab se expensive purchase kis product ki hui.
select p.product_id, p.product_name from "products" p 
where p.product_id = (
select pi.product_id from "purchase_items" pi where pi.purchase_price = 
(select max(purchase_price) from "purchase_items"))

--9. Har product ki current stock nikalo (Purchased Qty - Sold Qty)

select * from "sale_items" si

select p.product_id, p.product_name, pi.purchase_id, pi.qty as purchased_qty, pi.purchase_price, pi.purchase_date, 
si.sale_item_id, si.quantity as sale_quantity, COALESCE(pi.qty, 0) - COALESCE(si.quantity, 0) as sold_quantity 
from "products" p 
inner join "purchase_items" pi on p.product_id = pi.product_id  
inner join "sale_items" si on pi.product_id = si.product_id 

SELECT 
    p.product_id, 
    p.product_name, 
    pur_items.purchase_id, 
    COALESCE(pur_items.purchased_qty, 0) AS purchased_qty, 
    pur_items.purchase_price, 
    pur_items.purchase_date, 
    sal_items.sale_item_id, 
    COALESCE(sal_items.sale_quantity, 0) AS sale_quantity, 
    (COALESCE(pur_items.purchased_qty, 0) - COALESCE(sal_items.sale_quantity, 0)) AS remaining_stock
FROM "products" p
-- Pehli Subquery: Purchase data lane ke liye
LEFT JOIN (
    SELECT 
        product_id, 
        purchase_id, 
        qty AS purchased_qty, 
        purchase_price, 
        purchase_date 
    FROM "purchase_items"
) AS pur_items ON p.product_id = pur_items.product_id
-- Doosri Subquery: Sales data lane ke liye
LEFT JOIN (
    SELECT 
        product_id, 
        sale_item_id, 
        quantity AS sale_quantity 
    FROM "sale_items"
) AS sal_items ON p.product_id = sal_items.product_id;

--10. Jo products out of stock hain.
select p.product_id, p.product_name, pi.purchase_id, pi.purchase_date, COALESCE(pi.purchased_qty, 0) as purchased_quantity,
COALESCE(si.sold_quantity, 0) as sale_quantity, (COALESCE(pi.purchased_qty, 0) - COALESCE(si.sold_quantity, 0)) 
as remaining_qty from "products" p 
left join (select purchase_id, product_id, qty as purchased_qty, purchase_date from "purchase_items")
as pi on p.product_id = pi.product_id 
left join (select sale_item_id, quantity as sold_quantity, product_id from "sale_items") 
as si on pi.product_id = si.product_id where (COALESCE(pi.purchased_qty, 0) - COALESCE(si.sold_quantity, 0)) = 0
-- By using group by.
SELECT 
    p.product_id, 
    p.product_name, 
    COALESCE(pi.total_purchased, 0) AS purchased_quantity, 
    COALESCE(si.total_sold, 0) AS sale_quantity, 
    (COALESCE(pi.total_purchased, 0) - COALESCE(si.total_sold, 0)) AS remaining_qty 
FROM "products" p 
LEFT JOIN (
    SELECT product_id, SUM(qty) AS total_purchased 
    FROM "purchase_items" 
    GROUP BY product_id
) pi ON p.product_id = pi.product_id 
LEFT JOIN (
    SELECT product_id, SUM(quantity) AS total_sold 
    FROM "sale_items" 
    GROUP BY product_id
) si ON p.product_id = si.product_id 
WHERE (COALESCE(pi.total_purchased, 0) - COALESCE(si.total_sold, 0)) = 0;

--11. Products jin ki sale average sale quantity se zyada hai.

select * from "sale_items" where quantity > (select avg(quantity) from "sale_items")

--12. Top purchased products.
SELECT 
    p.product_id, 
    p.product_name, 
    pi.purchase_id, 
    pi.purchase_price, 
    pi.purchase_date
FROM "products" p 
INNER JOIN "purchase_items" pi ON p.product_id = pi.product_id
INNER JOIN (
    SELECT product_id, MAX(purchase_id) as max_id
    FROM "purchase_items"
    GROUP BY product_id
) latest ON pi.product_id = latest.product_id AND pi.purchase_id = latest.max_id
ORDER BY pi.purchase_id DESC;

WITH RankedPurchases AS (
    SELECT 
        p.product_id, 
        p.product_name, 
        pi.purchase_id, 
        pi.purchase_price, 
        pi.purchase_date,
        ROW_NUMBER() OVER(PARTITION BY p.product_id ORDER BY pi.purchase_id DESC) as rn
    FROM "products" p 
    INNER JOIN "purchase_items" pi ON p.product_id = pi.product_id
)
SELECT product_id, product_name, purchase_id, purchase_price, purchase_date
FROM RankedPurchases
WHERE rn = 1
ORDER BY purchase_id DESC;

--13. Har customer ka outstanding balance.

CREATE TABLE "customer_invoices" (
    invoice_id INT PRIMARY KEY,
    customer_id INT,
    invoice_date DATE,
    due_amount DECIMAL(10,2)
);
CREATE TABLE "customer_ledger" (
    ledger_id INT PRIMARY KEY,
    customer_id INT,
    invoice_id INT NULL, 
    voucher_date DATE,
    debit DECIMAL(10,2),
    credit DECIMAL(10,2),
    FOREIGN KEY (invoice_id) REFERENCES customer_invoices(invoice_id)
);


INSERT INTO "customer_invoices" (invoice_id, customer_id, invoice_date, due_amount) VALUES
(101, 1, '2026-01-01', 10000.00),
(102, 2, '2026-02-01', 15000.00),
(103, 3, '2026-03-01', 8000.00), 
(104, 4, '2026-04-01', 12000.00),
(105, 5, '2026-05-01', 9000.00), 
(106, 1, '2026-05-20', 5000.00), 
(107, 2, '2026-04-10', 8000.00), 
(108, 3, '2026-03-01', 6000.00),  
(109, 4, '2026-01-15', 7000.00),  
(110, 5, '2026-06-01', 3000.00);  

INSERT INTO "customer_ledger" (ledger_id, customer_id, invoice_id, voucher_date, debit, credit) VALUES
(1, 1, 101, '2026-01-01', 10000.00, 0.00),    
(2, 1, NULL, '2026-01-10', 0.00, 3000.00),    
(11, 1, 106, '2026-05-20', 5000.00, 0.00),    
(3, 2, 102, '2026-02-01', 15000.00, 0.00),    
(4, 2, NULL, '2026-02-15', 0.00, 5000.00),    
(12, 2, 107, '2026-04-10', 8000.00, 0.00),    
(5, 3, 103, '2026-03-01', 8000.00, 0.00),     
(6, 3, NULL, '2026-03-20', 0.00, 2000.00),    
(13, 3, 108, '2026-03-01', 6000.00, 0.00),    
(7, 4, 104, '2026-04-01', 12000.00, 0.00),    
(8, 4, NULL, '2026-04-10', 0.00, 7000.00),     
(14, 4, 109, '2026-01-15', 7000.00, 0.00),     
(9, 5, 105, '2026-05-01', 9000.00, 0.00),     
(10, 5, NULL, '2026-05-15', 0.00, 1000.00),    
(15, 5, 110, '2026-06-01', 3000.00, 0.00); 

WITH CustomerSummary AS (
    SELECT c.customer_id, c.customer_name 
    FROM "customers" c
),
CreditSummary AS (
    SELECT customer_id, COALESCE(SUM(credit), 0) AS total_credit
    FROM "customer_ledger"
    GROUP BY customer_id
),
InvoiceRunningDebit AS (
    SELECT 
        invoice_id,
        customer_id,
        due_amount,
        SUM(due_amount) OVER (PARTITION BY customer_id ORDER BY invoice_id) AS running_debit
    FROM "customer_invoices"
)
SELECT 
    cs.customer_name,
    i.invoice_id,
    i.due_amount AS original_invoice_amount,
    c.total_credit AS customer_total_credit,
    
    -- 1. Is invoice se pehle purane bills mein kitna cash use ho chuka tha
    CASE 
        WHEN (i.running_debit - i.due_amount) < c.total_credit THEN (i.running_debit - i.due_amount)
        ELSE c.total_credit
    END AS credit_used_before,

    -- 2. Is specific invoice par kitna cash minus/apply hua
    CASE 
        WHEN c.total_credit >= i.running_debit THEN i.due_amount
        WHEN c.total_credit <= (i.running_debit - i.due_amount) THEN 0.00
        ELSE (c.total_credit - (i.running_debit - i.due_amount))
    END AS credit_applied_to_this_invoice,

    -- 3. Bacha hua final outstanding bill amount
    CASE 
        WHEN c.total_credit >= i.running_debit THEN 0.00
        WHEN c.total_credit <= (i.running_debit - i.due_amount) THEN i.due_amount
        ELSE (i.running_debit - c.total_credit)
    END AS invoice_outstanding_balance

FROM InvoiceRunningDebit i
LEFT JOIN CreditSummary c ON i.customer_id = c.customer_id
LEFT JOIN CustomerSummary cs ON i.customer_id = cs.customer_id
ORDER BY i.customer_id, i.invoice_id;

--14. Accounts jin mein debit credit se zyada hai.
SELECT 
    cl.customer_id,
    COALESCE(SUM(cl.debit), 0) AS total_debit,
    COALESCE(SUM(cl.credit), 0) AS total_credit,
    (COALESCE(SUM(cl.debit), 0) - COALESCE(SUM(cl.credit), 0)) AS outstanding_balance
FROM "customer_ledger" cl
GROUP BY cl.customer_id
HAVING COALESCE(SUM(cl.debit), 0) > COALESCE(SUM(cl.credit), 0);


-- debit total = 83000
-- credit total = 18000










