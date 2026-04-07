CREATE database Project;

USE Project;

CREATE TABLE Customers(
CustomerID int primary key,
FirstName varchar(50),
LastName varchar(50),
Email varchar(50),
RegistrationDate date);

insert into Customers(CustomerID,FirstName,LastName,Email,RegistrationDate)
values(1,'Om','Gajjar','omgajjar@gmail.com','2022-02-03'),
(2,'Kelvin','Badeliya','kelvin@gmail.com','2021-11-02'),
(3,'Harsh','Patel','harsh@gmail.com','2022-02-15');

create table Orders( 
OrderID int primary key,
CustomerID int,
OrderDate date,
TotalAmount dec(10,2),
foreign key (CustomerID) references Customers(CustomerID));

insert into Orders(OrderID,CustomerID,OrderDate,TotalAmount)
values(1,1,'2023-03-15',150.75),
(2,2,'2023-04-29',251.51),
(3,2,'2023-07-30',350.85),
(4,3,'2024-07-15',500);

create table Employees(
EmployeeID int primary key,
FirstName varchar(50),
LastName varchar(50),
Department varchar(50),
HireDate date,
Salary dec(10,2));

insert into Employees(EmployeeID,FirstName,LastName,Department,HireDate,Salary)
values(1,'Mark','Johnson','Sales','2020-01-19',50000),
(2,'Kelvin','Badeliya','IT','2021-03-20',65000),
(3,'Harsh','Patel','HR','2023-05-06',45000);

select OrderID,OrderDate,FirstName,LastName,TotalAmount 
from Orders
inner join Customers
on Orders.CustomerID=Customers.CustomerID;

select o.OrderID,c.CustomerID,c.FirstName,c.LastName,o.TotalAmount 
from Customers c
left join Orders o
on c.CustomerID=o.CustomerID;

select o.OrderID,o.CustomerID,c.FirstName,c.LastName,o.TotalAmount
from Orders o
right join Customers c
on o.CustomerID=c.CustomerID;

select o.OrderID,c.CustomerID,o.OrderDate,c.FirstName,c.LastName,o.TotalAmount
from Customers c
left join Orders o
on c.CustomerID=o.CustomerID
union
select o.OrderID,o.CustomerID,o.OrderDate,c.FirstName,c.LastName,o.TotalAmount
from Orders o
right join Customers c
on o.CustomerID=c.CustomerID;

select * from Orders 
where TotalAmount > (select avg(TotalAmount) from Orders);

select * from Employees
where Salary > (select avg(Salary) from Employees);

select
    OrderID,
	OrderDate,
	year(OrderDate) AS Year, 
    month(OrderDate) AS Month
from Orders;

select
    OrderID,
    OrderDate,
    datediff(curdate(), OrderDate) AS Days_Difference
from Orders;

select
    OrderID,
    OrderDate,
    date_format(OrderDate, '%d-%m-%Y') AS converted_date
from Orders;

select
     CustomerID,
     concat(FirstName,' ',LastName) as Full_Name
from Customers;

select
     CustomerID,
     LastName,
     replace(LastName,'Gajjar','Peshavariya') as Updated_Name
from Customers;

select
     CustomerID,
     FirstName,
     upper(FirstName) as Update_FirstName,
	 LastName,
     lower(LastName) as Update_LastName
from Customers;

select
     CustomerID,
	 trim(Email) as Update_Email
from Customers;

select 
     OrderID,
     OrderDate,
     TotalAmount,
     sum(TotalAmount) over (order by OrderDate) as Running_Total
from Orders;

select 
     OrderID,
     TotalAmount,
     rank() over (order by TotalAmount) as Rank_Position
from Orders;

select 
     OrderID,
     TotalAmount,
     case
         when TotalAmount > 1000 then '10% OFF'
         when TotalAmount > 500 then '5% OFF'
         else 'No Discount'
	end as Discount
from Orders;

select 
     EmployeeID,
     FirstName,
     Salary,
     case
         when Salary > 50000 then 'High'
         when Salary > 45000 then 'Medium'
         else 'Low'
     end as Salary_Category
from Employees;
