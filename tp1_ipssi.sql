Create database ipssi;
use ipssi;
-- Salesman · tables salesman (6), customer (8) et orders (12)
-- MySQL 8 · à exécuter dans le schéma de votre choix (voir LISEZMOI.md à la racine)
-- Le script supprime puis recrée ses tables : le relancer remet les données à zéro.

SET NAMES utf8mb4;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS salesman;

CREATE TABLE customer (
    customer_id numeric(5,0),
    cust_name character varying(30),
    city character varying(15),
    grade numeric(3,0),
    salesman_id numeric(5,0)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO customer (customer_id, cust_name, city, grade, salesman_id) VALUES
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3007, 'Brad Davis', 'New York', 200, 5001),
(3005, 'Graham Zusi', 'California', 200, 5002),
(3008, 'Julian Green', 'London', 300, 5002),
(3004, 'Fabian Johnson', 'Paris', 300, 5006),
(3009, 'Geoff Cameron', 'Berlin', 100, 5003),
(3003, 'Jozy Altidor', 'Moscow', 200, 5007),
(3001, 'Brad Guzan', 'London', NULL, 5005);



CREATE TABLE salesman (
    salesman_id numeric(5,0),
    name character varying(30),
    city character varying(15),
    commission numeric(5,2)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO salesman (salesman_id, name, city, commission) VALUES
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', 0.13),
(5005, 'Pit Alex', 'London', 0.11),
(5006, 'Mc Lyon', 'Paris', 0.14),
(5007, 'Paul Adam', 'Rome', 0.13),
(5003, 'Lauson Hen', 'San Jose', 0.12);


CREATE TABLE orders (
    ord_no numeric(5,0) NOT NULL,
    purch_amt numeric(8,2) DEFAULT 0,
    ord_date date,
    customer_id numeric(5,0) NOT NULL,
    salesman_id numeric(5,0) NOT NULL
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO orders (ord_no, purch_amt, ord_date, customer_id, salesman_id) VALUES
(70009, 270.65, '2012-09-10', 3001, 5005),
(70002, 65.26, '2012-10-05', 3002, 5001),
(70004, 110.50, '2012-08-17', 3009, 5003),
(70005, 2400.60, '2012-07-27', 3007, 5001),
(70008, 5760.00, '2012-09-10', 3002, 5001),
(70010, 1983.43, '2012-10-10', 3004, 5006),
(70003, 2480.40, '2012-10-10', 3009, 5003),
(70011, 75.29, '2012-08-17', 3003, 5007),
(70013, 3045.60, '2012-04-25', 3002, 5001),
(70001, 150.50, '2012-10-05', 3005, 5002),
(70007, 948.50, '2012-09-10', 3005, 5002),
(70012, 250.45, '2012-06-27', 3008, 5002);
Select salesman_id,name,city,commission  From salesman
where city ="Paris" or  city = "Rome";
Select * from orders where purch_amt between 500 and 4000 
and purch_amt !="948.50" and purch_amt != "1983.43";
SELECT
    c.cust_name AS nom_client,
    c.city AS ville_client,
    s.name AS vendeur,
    s.city AS ville_vendeur,
    s.commission
FROM customer c
INNER JOIN salesman s
    ON c.salesman_id = s.salesman_id
WHERE c.city != s.city
AND s.commission > 0.12;
INSERT INTO salesman (salesman_id, name, city, commission)
VALUES (5017, 'OJ Simpsons', 'Florida', 0.15);
SELECT
    o.ord_no,
    o.ord_date,
    o.purch_amt,
    c.cust_name,
    c.grade,
    s.name AS vendeur,
    s.commission
FROM orders o
INNER JOIN customer c
    ON o.customer_id = c.customer_id
INNER JOIN salesman s
    ON o.salesman_id = s.salesman_id;
    SELECT
    o.ord_no,
    o.purch_amt,
    o.ord_date,
    o.customer_id,
    c.cust_name,
    c.city,
    c.grade,
    o.salesman_id,
    s.name,
    s.commission
FROM orders o
INNER JOIN customer c
    ON o.customer_id = c.customer_id
INNER JOIN salesman s
    ON o.salesman_id = s.salesman_id;
SELECT
    c.cust_name,
    c.city,
    o.ord_no,
    o.ord_date,
    o.purch_amt
FROM customer c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY o.ord_date ASC;