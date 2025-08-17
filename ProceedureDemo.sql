use candystore1;

delimiter //
create procedure updatewage (in emp_id BIGINT, in new_wage decimal(13,2))
BEGIN 
update employees
set hourly_wage = new_wage
where employee_id = emp_id;
END //
DELIMITER ;

call updatewage(1, 700);

use candystore1;
select * from employees;

DELIMITER //
create procedure AddEmployee(
In emp_id BIGINT, 
In fname varchar(50),
In lname varchar(50),
In h_date date,
In desg varchar(50),
In wage Decimal(13,2)
)

Begin 
Insert into employees values (emp_id, fname, lname, h_date, desg, wage);
End //
DELIMITER ;

call AddEmployee(7, 'Suraj', 'Kumar', '2024-06-01', 'Manager', 850.00);

delimiter // 
create procedure HighRatedEmployees()
BEGIN 
select e.employee_id, e.first_name, e.last_name, avg(r.customer_rating) As avg_rating
from employees e
Join customer_reviews r on e.employee_id = r.employee_id
group by e.employee_id
having avg_rating > 4.5;
END //
DELIMITER ;

call HighRatedEmployees();


delimiter //
create procedure comparewages()
Begin
select e1.employee_id, e1.hourly_wage as new_wage, e2.hourly_wage As old_wage
from candystore.employees e1
join candystore_old.employees e2 on e1.employee_id = e2.employee_id
where e1.hourly_wage != e2.hourly_wage;
End //
Delimiter ; 

drop procedure comparewages;

call comparewages();
