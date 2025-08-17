-- ACID Properties......

-- Atomicity - all or nothing
-- Consistency
-- Isolation - comes with a cost of comprising the speed of the application.
-- Durability - 

-- ETL (Extract, Trasnform, Load)

-- Data Anomalies - Lack of normalization. (Key Concept)
-- Integrity
-- Reducing the redundancy

-- inserting - inconsistency, redundancy or loss of data integrity
-- Updating - inconsistency, redundancy or loss of data integrity
-- Deleting - inconsistency, redundancy or loss of data integrity

-- Insertion Anomaly
-- Update Anomaly
-- Deletion Anomaly

-- Normalization - decomposing complex and unstructured database tables into simpler and smaller tables.

-- Process of Normization - It is carried out through a series of stages.
-- Series of Stages - Normal Forms
-- Each Normal form - Addresses specific types of redundancy and dependency issues.

-- First Normal Form (1NF) - Tabular, unique row for each record and each column must contain atomic (indivisible) values. No repeating groups or arrays in a single column.

-- Bad Example - 1NF is violated.
-- Roll No, Student Name, Course Erolled
-- 1,       Ram            BA, HR
-- 2,       Shyam          Marketing, Finance

-- Correct Example - 1NF is complied
-- Roll No, Student Name, Course Erolled
-- 1,       Ram            BA
-- 1,       Ram            Marketing
-- 2,       Shyam          Marketing
-- 2,       Shyam          Finance

-- 1NF ensures that can be effectively analysed and queried.

-- Second Normal Form (2NF) - Builds upon 1NF & fixes the partial dependency by decomposing the table into smaller tables and structures.

-- Bad Example - 2NF is violated.
-- Student ID, Student Name, Course Erolled, Course ID, Grade
-- 1,       Ram            BA              011          25
-- 1,       Ram            Marketing       012          50 
-- 2,       Shyam          Marketing       012          75
-- 2,       Shyam          Finance         014          40

-- Correct Example A - 2NF is complied. (Student Table)
-- Student ID, Student Name, Course Erolled
-- 1,       Ram            BA              
-- 1,       Ram            Marketing        
-- 2,       Shyam          Marketing       
-- 2,       Shyam          Finance         

-- Correct Example B- 2NF is complied. (Course Table)
-- Student ID,  Course Erolled, Course ID, Grade
-- 1,           BA              011          25
-- 1,           Marketing       012          50 
-- 2,           Marketing       012          75
-- 2,           Finance         014          40

-- Third Normal Form (3NF) - Removes transitive dependencies.

-- Bad Example of 3NF - Showcasing a case of Transitive dependency.
-- Emp ID, Department Name, Dept Location (Dept Location has no direct association with emp id)

-- Correct Example of 3NF - One Employee Table & Department Table
-- Emp ID, Department Name
-- Department Id, Department Name, Department Location

-- Boyce - Codd Normal Form (BCNF)
-- Transaction id, Customer id, Product id, Campaign ids………

-- Importance of Normalization:
-- Ensures data consistency.
-- Ensures reduction in data redundancy.
-- Ensures Data integrity.
-- Ensures data modifications do not violate logical data structure.

-- Denormalization - Useful for performance or read intensive environments, Normalization might lead to slower queries, hence denormalization is a selective process.
-- To optimize the read performance and reduce the number of joins.

create schema normalization1;

use normalization1;

create table sale_raw_table (
orderid int not null,
customername varchar(100),
customercity varchar(100),
productid varchar(50),
productname varchar(100),
quantity int,
unitprice decimal(5,1),
salesperson varchar(100)
);

select * from sale_raw_table;

INSERT INTO sale_raw_table VALUES
(101, 'Amit Sharma', 'Delhi', 'P01', 'Pen', 10, 5.00, 'Rajiv'),
(102, 'Amit Sharma', 'Delhi', 'P02', 'Pencil', 5, 2.00, 'Rajiv'),
(103, 'Neha Verma', 'Mumbai', 'P01', 'Pen', 7, 5.00, 'Sunita'),
(104, 'Rahul Yadav', 'Lucknow', 'P03', 'Notebook', 3, 20.00, 'Rajiv'),
(105, 'Anjali Rao', 'Bangalore', 'P04', 'Marker', 6, 10.00, 'Sunita'),
(106, 'Amit Sharma', 'Delhi', 'P03', 'Notebook', 2, 20.00, 'Rajiv'),
(107, 'Neha Verma', 'Mumbai', 'P02', 'Pencil', 10, 2.00, 'Sunita'),
(108, 'Ravi Kumar', 'Chennai', 'P05', 'Eraser', 4, 1.50, 'Alok'),
(109, 'Ravi Kumar', 'Chennai', 'P01', 'Pen', 2, 5.00, 'Alok'),
(110, 'Anjali Rao', 'Bangalore', 'P02', 'Pencil', 8, 2.00, 'Sunita');

select * from sale_raw_table;

-- Insertion Anomaly: Ehat if we want to enter a new customer but no order yet? - Solution is to comply with 2NF of Normalization.

INSERT INTO sale_raw_table (
    OrderID, CustomerName, CustomerCity, ProductID, ProductName, Quantity, UnitPrice, Salesperson
)
VALUES (
    NULL, 'Karan Mehta', 'Hyderabad', NULL, NULL, NULL, NULL, NULL
);

select * from sale_raw_table;

-- Updte Anomaly: Change "Amit Sharma's" city from delhi to Noida (must change multiple rows).

update sale_raw_table
set customercity = 'Noida'
where customername = 'Amit Sharma' and customercity = 'Delhi';

set SQL_SAFE_UPDATES = 0;

update sale_raw_table
set customercity = 'Noida'
where customername = 'Amit Sharma' and customercity = 'Delhi';

set SQL_SAFE_UPDATES = 1;

select * from sale_raw_table;

-- Deletion Anomaly: If orderid 101 is deleted, we may loose the customer info.

delete from sale_raw_table
where orderid = 101;

set SQL_SAFE_UPDATES = 0;

delete from sale_raw_table
where orderid = 101;

set SQL_SAFE_UPDATES = 1;

select * from sale_raw_table;

-- First Normal Form (1NF)
-- Second Normal Form (2NF)
-- Third Normal Form (3NF)
-- BCNF (Boyce - Codd Normal Form)

Create Table customers (
CustomerID int primary key,
customername varchar(100),
customercity varchar(100)
);

INSERT INTO customers VALUES
(1, 'Amit Sharma', 'Delhi'),
(2, 'Neha Verma', 'Mumbai'),
(3, 'Rahul Yadav', 'Lucknow'),
(4, 'Anjali Rao', 'Bangalore'),
(5, 'Ravi Kumar', 'Chennai');

select * from customers;

create table products (
productid varchar(50) primary key,
productname varchar(100),
unitprice decimal(5,1)
);

INSERT INTO products VALUES
('P01', 'Pen', 5.00),
('P02', 'Pencil', 2.00),
('P03', 'Notebook', 20.00),
('P04', 'Marker', 10.00),
('P05', 'Eraser', 1.50);

select * from products;

drop table products;

create table Salespersons (
SalespersonID int primary key,
SalespersonName Varchar(100)
);

INSERT INTO salespersons VALUES
(1, 'Rajiv'),
(2, 'Sunita'),
(3, 'Alok');

select * from salespersons;

create table orders (
orderid int primary key,
CustomerID int,
SalespersonID int,
Foreign key (CustomerID) references customers(CustomerID),
Foreign Key (SalespersonID) references Salespersons(SalespersonID)
);

INSERT INTO orders VALUES
(101, 1, 1),  -- Amit Sharma, Rajiv
(102, 1, 1),
(103, 2, 2),  -- Neha Verma, Sunita
(104, 3, 1),  -- Rahul Yadav, Rajiv
(105, 4, 2),  -- Anjali Rao, Sunita
(106, 1, 1),
(107, 2, 2),
(108, 5, 3),  -- Ravi Kumar, Alok
(109, 5, 3),
(110, 4, 2);

select * from orders;

create table order_details (
orderid int,
productid varchar(50),
quantity int,
primary key (orderid, productid), -- Each combination of order and product can appear once in the table, which means I can't have duplicate entries for the same product in the same order)
foreign key (orderid) references orders(orderid),
foreign key (productid) references products(productid) -- Many to many relationships.......
);

INSERT INTO order_details VALUES
(101, 'P01', 10),
(102, 'P02', 5),
(103, 'P01', 7),
(104, 'P03', 3),
(105, 'P04', 6),
(106, 'P03', 2),
(107, 'P02', 10),
(108, 'P05', 4),
(109, 'P01', 2),
(110, 'P02', 8);

select * from order_details;

--  Part 4: Third Normal Form (3NF). No transitive dependency (non-key → non-key via another non-key)
-- Already applied: salesperson is stored separately.

-- Part 5: BCNF (Boyce-Codd Normal Form). Every determinant is a candidate key.
-- Already applied in above structure.

select * from customers;
select * from products;
select * from salespersons;
select * from orders;
select * from order_details;

-- Denormalization - It is important where read operations outweigh write operations. This is used selectively by data designers.

SELECT 
    o.OrderID, c.CustomerName, c.CustomerCity, 
    p.ProductName, od.Quantity, p.UnitPrice, 
    s.SalespersonName
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
JOIN salespersons s ON o.SalespersonID = s.SalespersonID
JOIN order_details od ON o.OrderID = od.OrderID
JOIN products p ON od.ProductID = p.ProductID;





