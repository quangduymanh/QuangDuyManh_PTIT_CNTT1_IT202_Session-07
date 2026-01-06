drop database if exists c4_db;
create database c4_db;
use c4_db;
create table customers (
    id int primary key,
    name varchar(100) not null,
    email varchar(120) unique
);
create table orders (
    id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2)
);
insert into customers (id, name, email) values
(1,'nguyễn văn an','an@gmail.com'),
(2,'trần thị bình','binh@gmail.com'),
(3,'lê minh châu','chau@gmail.com'),
(4,'phạm quốc dũng','dung@gmail.com'),
(5,'hoàng thị em','em@gmail.com');
insert into orders (id, customer_id, order_date, total_amount) values
(101,1,'2024-09-01',1500000),
(102,1,'2024-09-05',2000000),
(103,2,'2024-09-03',1200000),
(104,3,'2024-09-04',900000),
(105,3,'2024-09-06',3000000),
(106,5,'2024-09-07',1800000);
select 
name,(select count(*)from orders where orders.customer_id = customers.id) as total_orders from customers;
