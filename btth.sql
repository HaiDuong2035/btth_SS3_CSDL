create database btth;
use btth;
create table products (
	id char(3) primary key,
    pro_name varchar(100) not null unique,
    size enum("L", "M", "XL", "S", "XXL") not null,
    price bigint not null check(price > 0)
);
insert into products(id, pro_name, size, price)
values ("P01", "Áo sơ mi trắng", "L", 250000),
("P02", "Quần Jean xanh", "M", 450000),
("P03", "Áo thun Basic", "XL", 150000);
update products
set price = 400000
where id = "P02";
set sql_safe_updates = 0;
update products
set price = price * 1.1
where 1=1;
delete from products
where id = "P03";