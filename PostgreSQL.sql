
create table catogories (
id integer generated always as identity primary key,
name varchar(100) not null unique
)
select * from catogories;



create table products(
id integer generated always as identity primary key,
name varchar(100)not null,
description text, 
price numeric(10 , 2) not null check(price > 0) ,
stock integer default 0 check(stock >= 0),
category_id integer references catogories(id),
is_available boolean default true,
created_at timestamp default current_timestamp
);

select *  from products

insert into catogories(name)
values('Electronics'),
      ('Accessories'),
	  ('Furniture')

select *  from catogories


insert into products(name,description, price, stock , category_id)
 values('Laptop' , 'Gaming laptop' , 80000 , 5 ,1 ),
 ('Mouse' , 'Wireless Mouse' , 1000 ,  10 , 2 ),
 ('Keyboard' , 'Mechanical Keyboard', 5000 , 5 , 2),
 ('Monitor', 'Full HD Monitor', 25000 , 5 , 1),
 ('Chair' , 'Office Chair' , 5000 , 15 , 3),
 ('Headphones' , 'Bluetooth headphones' , 4500 , 20 , 2),
 ('Desktop' , 'Gaming desktop' , 120000 , 5, 1)
 
select * from products


select id , name , price, stock from products where id= 1

select id , name , price, stock from products where price between 2000 and 5000 order by price Asc

 select id , name, price, stock from products order by stock ASC

 select id, name , price , stock from products order by stock Desc
 select  id , name , price , stock from products order by price asc
 
 select  id , name , price , stock from products order by price DESC


select id, name, price , stock from products order by id asc limit 3 offset 5

select *  from products where not stock > 10

select *  from products where price > 3000 and stock < 5
select *  from products where price > 3000 or stock < 5

select *  from products where category_id =1 or  category_id = 2

select *  from products where category_id in(1 , 3)

select count(*) as total_product from products

select sum(stock) as total_stock from products

select avg(price) as total_price from 


select count(*) as total from products

select sum (stock) as toatal_stock from products

select avg(price) as avg_stock from products

select min(price) as lowest_price from products

select max(price) as highest_price from products


select category_id , count(*) as total from products group by category_id
select category_id , sum(stock) as total_stock from products group by category_id

select category_id , count(*)as total from products group by category_id having count(*) > 2



select p.name , p.price , c.name from products as p inner join catogories as c on 
p.category_id =  c.

select c.name as category  , p.name as product from
catogories as c left join products as p ON c.id = p.category_id

select c.name as category , p.name as product from catogories as c right join products as p 
on c.id = p.category_id

select p.name as  product, c.name as category from
products as p right join catogories as c ON p.category_id =  c.id 

SELECT
    p.name AS product,
    c.name AS category
FROM products AS p
RIGHT JOIN catogories AS c
ON p.category_id = c.id;



