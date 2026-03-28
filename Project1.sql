create database db;

use db;

create table customers(customerID int primary key, Name varchar(50),Email varchar(50),Address varchar(50));

 insert into customers(customerId, Name, Email, Address) 
 values(1,'om','om@gmail.com','Rajokt'),
 (2,'kelvin','kelvin@gmail.com','Surat'),
 (3,'harsh','harsh@gmail.com','Rajokt'),
 (4,'Ram','Ram@gmail.com','Ahmedabad'),
 (5,'jay','jaygmail.com','Rajokt'),
 (6,'Alice','Alice@gmail.com','Bhuj');
 
 select * from customers;
 
update customers
set Address = 'Ahmedabad, India'
where customerID = 1;

delete from customers where customerId=4;

select * from customers where Name='Alice';


create table Orders(orderID int primary key, customerID int,OrderDate date, TotalAmount int,
foreign key (customerID) references customers(customerID));

insert into Orders(orderID, customerID, OrderDate, TotalAmount)
values(1,1,'2026-02-12',7000),
(2,3,'2026-02-15',1000),
(3,2,'2026-03-12',2000),
(4,6,'2026-02-27',6000),
(5,5,'2026-03-27',8000);

select * from Orders where CustomerID = 1;

update Orders
set TotalAmount= 9000
where orderID=2;

delete from Orders where orderID=5;

select * from Orders
where OrderDate >= CURDATE() - INTERVAL 30 DAY; 

select max(TotalAmount) as Highest from Orders;

select min(TotalAmount) as Lowest from Orders;

select avg(TotalAmount) as Average from Orders;


create table Products(ProductID int primary key, ProductName varchar(40), Price int, Stock int);

insert into Products(ProductID, ProductName, Price, Stock) 
values(1,'Laptop',59999,10),
(2,'Mouse',500,50),
(3,'KeyBoard',1500,20),
(4,'Monitor',11999,5),
(5,'Headphones',2000,0);

select * from Products order by Price desc;

update Products set Price=600
where ProductID=2;

set sql_safe_updates = 0;
delete from Products where Stock = 0;

select * from Products where Price>=500 and Price<=2000;

select max(Price) as Most_Expensive from Products;
select min(Price) as Cheapest from Products;


create table OrderDetails(orderdetailID int primary key, orderID int, productID int, Quantity int, SubTotal int,
foreign key (orderID) references orders(OrderID),
foreign key (productID) references Products(ProductID));

insert into OrderDetails(orderdetailID, orderID, productID, Quantity, SubTotal)
values(1, 1, 1, 1, 50000),
(2, 1, 2, 2, 1000),
(3, 2, 3, 1, 1500),
(4, 3, 4, 1, 12000),
(5, 4, 2, 3, 1500);

select * from Orderdetails where orderID = 2;

select sum(SubTotal) as Total_Revenue from Orderdetails;

select * from Orderdetails order by Quantity desc limit 3;

select ProductID, count(*) as Times_Sold 
from OrderDetails group by ProductID;
