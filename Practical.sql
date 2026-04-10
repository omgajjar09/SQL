create database SLMS;

use SLMS;

create table Authors(
author_id int primary key,
name varchar(50),
email varchar(50));

insert into Authors(author_ID,name,email)
values(101,'Vyasa','vyasa@gmail.com'),
(102,'Valmiki','valmiki@gmail.com'),
(103,'Robert Kiyosaki','robert@gmail.com'),
(104,'Chetan Bhagat','chetan@gmail.com'),
(105,'J.K. Rowling','jk@gmail.com');

create table Books(
book_id int primary key,
title varchar(50),
author_id int,
category varchar(50),
isbn varchar(50),
published_date date,
price dec(10,2),
available_copies int,
foreign key (author_id) references Authors(author_id));

insert into Books(book_id,title,author_id,category,isbn,published_date,price,available_copies)
values(1,'THE BHAGAVAD GITA',101,'Spiritual','1234567890','2000-01-01',500.00,10),
(2,'THE RAMAYANA',102,'Mythology','1234567891','2001-02-01',450.00,15),
(3,'Rich Dad Poor Dad',103,'Finance','1234567892','2015-03-01',250.00,20),
(4,'Half Girlfriend',104,'Novel','1234567894','2016-10-01',350.00,5),
(5,'Harry Potter',105,'Fantasy','1234567895','2005-07-01',600,0),
(6,'The Alchemist',102,'Fiction','1234567896','1998-05-01',300,8),
(7,'Python Basics',103,'Science','1234567897','2022-01-01',700,12);

create table Members(
member_id int primary key,
name varchar(50),
email varchar(50),
phone_number varchar(15),
membership_date date);

insert into Members(member_id,name,email,phone_number,membership_date)
values(251,'Om','omgajjar@gmail.com','7874729926','2024-05-12'),
(252,'Kelvin','kelvin@gamil.com','6355849747','2025-08-16'),
(253,'Harsh','harsh@gmail.com','9825218284','2023-06-30'),
(254,'Rahul','rahul@gmail.com','9928966910','2023-02-10'),
(255,'Amit','amit@gmail.com','9978759591','2021-01-10');

create table Transactions(
transaction_id int primary key,
member_id int,
book_id int,
borrow_date date,
return_date date,
fine_amount dec(10,2),
foreign key(member_id) references Members(member_id),
foreign key(book_id) references Books(book_id));

insert into Transactions(transaction_id,member_id,book_id,borrow_date,return_date,fine_amount)
values(1,251,1,'2025-09-01','2025-10-01',100),
(2,252,2,'2025-10-15','2025-10-25',50),
(3,253,3,'2025-11-05','2025-12-12',150),
(4,251,2,'2025-01-01','2025-01-10',20),
(5,251,3,'2025-02-01','2025-02-10',30),
(6,251,4,'2025-03-01','2025-03-10',40),
(7,251,5,'2025-04-01','2025-04-10',50),
(8,252,1,'2025-05-01','2025-05-10',60);

-- Authors Table
insert into Authors(author_ID,name,email)
values(106,'Paulo Coelho','paulo@gmail.com');

-- Books Table
insert into Books(book_id,title,author_id,category,isbn,published_date,price,available_copies)
values(8,'Advanced SQL',103,'Science','1234567898','2023-03-10',800,6);

-- Members Table
insert into Members(member_id,name,email,phone_number,membership_date)
values(256,'Riya','riya@gmail.com','9998959865','2019-07-15');

update Books
set available_copies=available_copies-1
where book_id=1;

update Books
set available_copies=available_copies + 1
where book_id=1;

set sql_safe_updates=0;
delete from Members
where member_id not in(select distinct member_id
from Transactions
where borrow_date >= date_sub(curdate(), interval 1 year));

-- Retrieve Books with available copies
select * from Books 
where available_copies >0;
select * from Books;

-- Book published after the year 2015. 
select * from Books
where published_date >'2015-01-01';

-- Top 5 most expensive book 
select * from Books
order by price desc
limit 5;

-- Find the member who joined before 2022.
select * from Members
where  membership_date <'2022-01-01';

select * from Books 
where category = 'Science' and price < 500;

-- Find all book that are NOT available for borrowing.
select * from Books 
where available_copies=0;

-- Members joined after 2020 or borrowed more than 3 books
select * from Members
where membership_date >'2020-01-01' 
or member_id in(
		select member_id
		from Transactions
		group by member_id
		having count(book_id) > 3);
        
select * from Books
order by title asc;    

-- Disply the number of books borrowed by each member. 
select member_id, count(book_id) as total_books
from Transactions
group by member_id;

-- Group books by category and show the total books.
select category, count(*) as total_books  
from Books
group by category;      

select category, count(*) as total_books  
from Books
group by category;   

select avg(price) as Average_price
from Books;

select book_id, count(*) as borrow_count
from Transactions
group by book_id
order by borrow_count desc
limit 1;

select sum(fine_amount) as total_fine
from Transactions;

select b.title, a.name as author_name
from Books b
inner join Authors a
on b.author_id = a.author_id;

select m.name, t.book_id
from Members m 
left join Transactions t
on m.member_id = t.member_id;

select b.* from Transactions t
right join Books b
on t.book_id= b.book_id
where t.book_id is null;

select * from Members m
left join Transactions t
on m.member_id = t.member_id
where t.member_id is null
union
select * from Members m
right join Transactions t
on m.member_id = t.member_id
where m.member_id is null;

select * from Books
where book_id in(select book_id from Transactions
where member_id in (select member_id from Members
where membership_date > '2022-01-01'));

select book_id
from Transactions
group by book_id
having count(*) = (
select max(cnt) from(
select count(*) as cnt
from Transactions
group by book_id) as temp);

select * from Members
where member_id not in(
select member_id from Transactions);

select year(published_date) as Year, count(*) as total_book
from Books
group by year(published_date);

select transaction_id,
datediff(return_date,borrow_date) as Days
from Transactions;

select date_format(borrow_date, '%d-%m-%Y') as Formatdate
from Transactions;

select upper(title) as Title 
from Books;

select trim(name) as Author_Name 
from Authors;

select name, ifnull(email,'Not Provided') as email 
from Members;

select book_id, count(*) as borrow_count,
rank() over (order by count(*) desc) as rank_no
from Transactions
group by book_id;

select member_id, count(*) as total_books,
sum(count(*)) over (order by member_id) as Cumulative_book
from Transactions
group by member_id;

select borrow_date, avg(count(*))
over (order by borrow_date
rows between 2 preceding and current row)
as moving_avg
from Transactions
group by borrow_date;

select m.member_id, m.name,
case
    when max(t.borrow_date) >= date_sub(curdate(), interval 6 month)
    then 'Active'
    else 'Inactive'
end as Membership_Status
from Members m
left join Transactions t
on m.member_id = t.member_id
group by m.member_id, m.name;

select title,
case
    when published_date > '2020-01-01' then 'New Arrival'
    when published_date < '2000-01-01' then 'Classic'
    else 'Regular'
end as category_type
from Books;