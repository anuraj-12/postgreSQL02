
create table products(
id serial primary key,
name varchar(100) not null,
price numeric (10 , 2) not null,
stock integer default 0 ,
created_at timestamp default current_timestamp
);

select *  from products

insert into products(name, price , stock)
values 
('Laptop', 80000, 10),
('Keyboard', 2500, 25),
('Mouse', 1500, 40),
('Monitor', 25000, 15);


select name, price, stock from products where id = 2

update products set price=30000 where id  =  4



select name, price from products  where price between 1000 and 2000

select  * from products where name like '%Laptop%'

select  * from products where name Ilike '%laptop%'

select name, price from products order by price ASC
select name , price from products order by price DESC

select id , name price from products order by id asc limit 5 offset 10