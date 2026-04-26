drop database if exists minimart;
create database minimart;
use minimart;

create table customers(
id int primary key auto_increment,
fullName varchar(50) not null,
phone varchar(11) not null unique,
address varchar(100) not null,
customer_type enum('normal','vip') not null
);

create table products (
id int primary key auto_increment,
product_name varchar(50) not null,
category varchar(50) not null,
price decimal (18,2) not null,
stock int not null
);

create table orders(
id int primary key auto_increment,
customer_id int,
foreign key (customer_id)references customers(id),
order_date date default(current_date()),
status enum('completed','cancelled') not null
);

create table order_details(
id int primary key auto_increment,
order_id int,
foreign key(order_id) references orders(id),
product_id int,
foreign key (product_id)references products(id),
quantity int not null,
total_price decimal(18,2) not null
);

INSERT INTO customers (fullName,phone, address, customer_type) 
VALUES
('Nguyễn Văn A','0901111111', 'Hà Nội', 'vip'),
('Trần Thị B','0902222222', 'TP.HCM', 'vip'),
('Lê Văn C','0903333333', 'Đà Nẵng', 'normal'),
('Phạm Thị D','0904444444', 'Cần Thơ', 'normal'),
('Hoàng Văn E','0905555555', 'Hải Phòng', 'normal'),
('Nguyễn Minh F','0906666666', 'Huế', 'normal'),
('Trần Lan G','0907777777', 'Vinh', 'normal');

INSERT INTO products (product_name, category, price, stock) 
VALUES
('Điện thoại iPhone 15', 'Điện tử', 25000000, 10),
('Laptop Dell XPS', 'Điện tử', 35000000, 5),
('Tai nghe Bluetooth', 'Điện tử', 1500000, 20),
('Nồi chiên không dầu', 'Gia dụng', 2500000, 15),
('Sinh tố', 'Nước giải khát', 50000, 30),
('Bàn chải điện', 'Gia dụng', 1200000, 10),
('C2', 'Nước giải khát', 12000, 8),
('Áo sơ mi nam', 'Thời trang', 500000, 50),
('Quần jean nam', 'Thời trang', 700000, 40),
('Áo thun local brand', 'Thời trang', 300000, 0); 

INSERT INTO orders (customer_id, order_date, status) 
VALUES
(1, '2026-04-20', 'completed'),
(2, '2026-04-21', 'completed'),
(3, '2026-04-22', 'completed'),
(4, '2026-04-23', 'cancelled'),
(5, '2026-04-24', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES

(1, 1, 1, 25000000),
(1, 3, 2, 3000000),
(1, 8, 1, 500000),

(2, 2, 1, 35000000),
(2, 4, 1, 2500000),
(2, 5, 1, 800000),

(3, 6, 1, 1200000),
(3, 7, 1, 4000000),
(3, 9, 2, 1400000),

(4, 8, 1, 500000),

(5, 1, 1, 25000000),
(5, 3, 1, 1500000);

update products
set stock = stock-5
where id =1;

 select * from products 
 where category = 'Nước giải khát' and price between 10000 and 50000;
 
 select * from customers
 where fullName like '%Nguyễn%' or address = 'Hà Nộii';
 
 select o.id, o.order_date, o.status , c.fullName
 from orders as o inner join customers as c
 on c.id = o.customer_id
 order by order_date;
 
 select c.fullName, o.order_date, p.product_name, od.quantity,od.total_price
 from customers as c inner join orders as o inner join products as p inner join order_details as od
on c.id = o.customer_id and p.id = od.product_id and o.id = od.order_id;

select fullName, customer_type
from customers
where id not in (
select customer_id
from orders
where customer_id is not null
);
 
 