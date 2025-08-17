create schema library_management;
drop schema library_management;
create schema bike_store;
use bike_store;
create table customers(
customer_id bigint unsigned NOT NULL primary key,
First_name varchar(50),
last_name varchar(50),
phone varchar(50),
email varchar(50)
)

select *from customers;
insert into customers values
(1,	'Debra', 'Burks',	987456321,	'debra.burks@yahoo.com'),
(2,	'Kasha', 'Todd',	321456987,	'kasha.todd@yahoo.com'),
(3, 'Tameka',	'Fisher',	125478963,	'tameka.fisher@aol.com'),
(4, 'Daryl','Spence',	123456789,	'daryl.spence@aol.com'),
(5, 'Charolette','Rice', 9163816003,'charolette.rice@msn.com')
;
commit;
select *from customers;
create table staffs(
staff_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
first_name varchar(50),
last_name varchar(50),
email varchar(50),
phone varchar(15)
)
select *from staffs;
insert into staffs values
(


