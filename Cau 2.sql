drop database if exists b2_db;
create database b2_db;
use b2_db;
create table products (
    id int primary key,
    name varchar(100) not null,
    price decimal(10,2)
);
create table order_items (
    order_id int,
    product_id int,
    quantity int
);

insert into products (id, name, price) 
values
(1,'chuột gaming',350000),
(2,'bàn phím cơ',1200000),
(3,'tai nghe',800000),
(4,'màn hình 24 inch',3500000),
(5,'laptop văn phòng',15000000),
(6,'usb 32gb',250000),
(7,'ổ cứng ssd',1800000);

insert into order_items (order_id, product_id, quantity) 
values
(101,1,2),
(101,2,1),
(102,3,1),
(103,5,1),
(104,4,2),
(105,7,1),
(106,2,3);

select *
from products
where id in (select product_id from order_items);
