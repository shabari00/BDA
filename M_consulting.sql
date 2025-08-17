create schema candystore1;
use candystore1;

create table employees (
employee_id BIGINT unsigned NOT NULL,
first_name varchar(50),
last_name varchar(50),
hire_date date not null,
position_desg varchar(50),
hourly_wage decimal(13,2),
primary key (employee_id)
)
 default charset =utf8mb4;

select *from employees;

insert into employees values
(1, 'Jim', 'John','2018-01-15', 'Manager',35),
(2, 'Wayland', 'Smithers','2018-01-15', 'Assistant Manager',30),
(3, 'Elizabeth', 'Boop','2019-02-01', 'Clerk',20),
(4, 'Margaret', 'Simpson','2019-02-01', 'Clerk',22),
(5, 'Lawrence', 'Bird','2019-12-15', 'Clerk',16),
(6, 'Santos', 'Halper','2019-12-15', 'Clerk',15)
;
commit;

select *from employees;

create table candyy_products (
candy_produt_id BIGINT unsigned NOT NULL,
name varchar(50),
cogs decimal (13,2),
price decimal (13,2)
)
default charset =utf8mb4;

select*from candyy_products;

insert into candyy_products values
(1, 'chocolate bar',0.25,1.5),
(2, 'fruit candy',0.3,1.5),
(3, 'candy cane',0.15,0.95),
(4, 'bubble gum',0.05,0.25),
(5, 'sour balls',0.1,0.5),
(6, 'popping candy',0.35,1.5);
commit;

select *from candyy_products;

create table customer1_review(
customer_review_id BIGINT unsigned NOT NULL,
employee_id BIGINT unsigned NOT NULL,
customer_rating BIGINT unsigned NOT NULL
)
default charset =utf8mb4;

select *from customer1_review;

insert into customer1_review values
(1,4,5),
(2,2,4),
(3,4,5),
(4,4,4),
(5,1,5),
(6,6,5),
(7,6,4),
(8,4,5),
(9,6,4),
(10,6,4),
(11,3,4),
(12,4,5),
(13,4,5),
(14,4,5),
(15,5,5),
(16,3,5),
(17,6,4),
(18,4,5),
(19,1,5),
(20,3,5),
(21,2,4),
(22,1,5),
(23,2,5),
(24,5,5),
(25,2,5),
(26,5,5),
(27,2,5),
(28,4,5),
(29,3,5),
(30,5,4),
(31,4,5),
(32,1,4),
(33,1,5);
commit;

select *from customer1_review;

create index idx_lastname on employees(last_name);

create index idx_position_wage on employees(position_desg, hourly_wage);
drop index idx_lastname on employees;
create index idx_lastname on employees(last_name);

select *from employees force index (idx_position_wage) where position_desg = "clerks";

select employee_id, cast(hourly_wage as char) as wage_string from employees;

select convert (hire_date, char)as hire_date_str from employees;


select *from employees;

select name, cast(price as unsigned ) as int_price from  candyy_products;

select name, round(price,0)as rounded_price from candyy_products;

select name, round(((price - cogs) / cogs) * 100 , 2) as markup_percent from candyy_products;

create schema candystore1_old;
use candystore1_old;
CREATE TABLE employees (
  employee_id BIGINT UNSIGNED NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50) ,
  hire_date DATE NOT NULL,
  position VARCHAR(50),
  hourly_wage DECIMAL(13,2),
  PRIMARY KEY (employee_id)
) DEFAULT CHARSET=UTF8MB4;
INSERT INTO employees VALUES
(1, 'Jim', 'John','2018-01-15', 'Manager',35),
(2, 'Wayland', 'Smithers','2018-01-15', 'Assistant Manager',30),
(3, 'Elizabeth', 'Boop','2019-02-01', 'Clerk',20),
(4, 'Margaret', 'Simpson','2019-02-01', 'Clerk',22),
(5, 'Lawrence', 'Bird','2019-12-15', 'Clerk',16),
(6, 'Santos', 'Halper','2019-12-15', 'Clerk',15)
;
COMMIT;
CREATE TABLE customer_reviews (
  customer_review_id BIGINT UNSIGNED NOT NULL,
  employee_id BIGINT UNSIGNED NOT NULL,
  customer_rating BIGINT UNSIGNED NOT NULL
) DEFAULT CHARSET=UTF8MB4;
INSERT INTO customer_reviews VALUES
(1,4,5),
(2,2,4),
(3,4,5),
(4,4,4),
(5,1,5),
(6,6,5),
(7,6,4),
(8,4,5),
(9,6,4),
(10,6,4),
(11,3,4),
(12,4,5),
(13,4,5),
(14,4,5),
(15,5,5),
(16,3,5),
(17,6,4),
(18,4,5),
(19,1,5),
(20,3,5),
(21,2,4),
(22,1,5),
(23,2,5),
(24,5,5),
(25,2,5),
(26,5,5),
(27,2,5),
(28,4,5),
(29,3,5),
(30,5,4),
(31,4,5),
(32,1,4),
(33,1,5)
;
COMMIT;

select *
from candystore1.employees e1
join candystore1_old.employees e2 on e1.employee_id = e2.employee_id
where e1.hourly_wage != e2.hourly_wage;

select r.customer_review_id, e.first_name, e.last_name, r.customer_rating
from customer_reviews r
join employees e on r.employee_id = e.employee_id;

use candystore1;
select *
from candystore1.employees e1
join candystore1_old.employees e2 on e1.employee_id = e2.employee_id
where e1.hourly_wage != e2.hourly_wage;

select r.customer_review_id, e.first_name, e.last_name, r.customer_rating
from customer_reviews r
join employees e on r.employee_id = e.employee_id;


show variables like  'secure_filr_priv';




