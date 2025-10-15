create database DataTransformer;

use DataTransformer;

create table customer(
	CustomerId int primary key auto_increment,
    Firstname varchar(50),
    LastName varchar(50),
    Email varchar(50),
    RegistrationDate date
);

insert into customer(FirstName, LastName, Email, RegistrationDate)
values('Alice', 'Barton', 'alice.barton@retailmail.com', '2023-01-20'),
('Robert', 'Clark', 'robert.clark@retailmail.com', '2022-05-10');

create table orders(
	OrderId int primary key,
	CustomerId int,
    OrderDate date,
    TotalAmount decimal(10,2),
    foreign key (CustomerId) references customer (CustomerId)
);

insert into orders(OrderId, CustomerId, OrderDate, TotalAmount)
values(201,1,'2024-01-10',350.99),
(202,2,'2024-01-15',115.45);

create table employees(
	EmployeeId int primary key auto_increment,
    FirstName varchar(50),
    LastName varchar(50),
    Department varchar(50),
    HireDate date,
    Salary int
);

insert into employees(FirstName, LastName, Department, HireDate, Salary)
values('Diana','Evans','Marketing','2021-08-01',62000),
('Gary','Hill','IT','2022-11-05',75000);

-- INNER JOIN
select OrderId, OrderDate, Totalamount,Firstname, lastname, Email 
from orders as o
join Customer c on o.CustomerId = c.CustomerId;

-- LEFT JOIN
select c.CustomerId,FirstName,LastName,OrderId,TotalAmount
from Customer as c
left join Orders as o on c.CustomerId = o.CustomerId;

-- RIGHT JOIN
select o.OrderId,o.TotalAmount,c.FirstName,c.LastName
from Customer c
right join Orders o on c.CustomerId = o.CustomerId;

-- FULL OUTER JOIN
select c.CustomerId, c.FirstName, c.LastName, o.OrderId, o.TotalAmount
from Customer c
left join Orders o on c.CustomerId = o.CustomerId
union
select c.CustomerId, c.FirstName, c.LastName, o.OrderId, o.TotalAmount
from Customer c
right join Orders o on c.CustomerId = o.CustomerId;

-- SUB QUERY FOR CUSTOMER TABLE
select c.CustomerId,c.FirstName,c.LastName,o.TotalAmount
from Customer c
join Orders o on c.CustomerId = o.CustomerId
where o.TotalAmount > (select avg(TotalAmount) from Orders);

-- SUB QUERY FOR EMPLOYEE TABLE
select EmployeeId,FirstName,LastName,Department,Salary
from Employees
where Salary > (select avg(Salary) from Employees);

-- EXTRACT YEAR AND MONTH
select OrderId,year(OrderDate) as OrderYear,month(OrderDate) as ordermonth from Orders;

-- CALCULATE DIFFERENCE BETWEEN TWO DATE
select OrderId,datediff(curdate(), OrderDate) as dayssinceorder from Orders;

-- FORMATE DATE
select OrderId,date_format(OrderDate, '%d-%b-%Y') as formattedorderdate from Orders;

-- CONCATENATE STRING
SELECT CustomerId,concat(FirstName,' ',LastName) as fullName from Customer;

-- REPLACE PART OF STRING
select replace(FirstName, 'Alice', 'Alicia') as updatedfirstname,LastName,Email from Customer;

-- UPPER AND LOWER CASE CONVERT 
select upper(FirstName) as upperfirstName,lower(LastName) as lowerlastName from Customer;

-- TRIM 
select trim(Email) as TrimEmail from Customer;

-- CALCULATE RUNNING TOTAL
select OrderId,CustomerId,TotalAmount,sum(TotalAmount) over (order by OrderDate) as runningtotal from Orders;

-- RANK ORDERS USING RANK()
select OrderId,CustomerId,TotalAmount,
rank() over (order by TotalAmount desc) as rankbyamount from Orders;

-- ASSIGN DISCOUNT
select OrderId,TotalAmount,
case
	when TotalAmount > 1000 then '10% off'
	when TotalAmount > 500 then '5% off'
	else '0% off'
end as discount 
from Orders;

-- CATEGORIZE EMPLOYEES SALARIES
select EmployeeId,FirstName,LastName,Salary,
case
	when Salary > 70000 then 'High'
	when Salary between 40000 and 70000 then 'Medium'
	else 'Low'
end as salary
from Employees;