drop database if exists ecommerce_db_c3;
create database ecommerce_db_c3;
use ecommerce_db_c3;
create table orders (
    id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2)
);
insert into orders (id, customer_id, order_date, total_amount) 
values
(101,1,'2024-09-01',1500000),
(102,2,'2024-09-02',2500000),
(103,3,'2024-09-03',1200000),
(104,4,'2024-09-04',4000000),
(105,5,'2024-09-05',1800000),
(106,1,'2024-09-06',3200000);
select *
from orders
where total_amount > (select avg(total_amount) from orders);
