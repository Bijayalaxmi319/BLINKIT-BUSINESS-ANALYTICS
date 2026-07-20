create database if not exists blinkit;
use blinkit;
select database();
drop table if exists blinkitsales;
create table blinkitsales(
orderid int primary key,
customerid varchar(50),
country varchar(50),
city varchar(50),
category varchar(50),
product varchar(50),
orderdate varchar(50),
qty varchar(50),
unitprice varchar(20),
discount varchar(20),
payment varchar(50),
deliverymin varchar(20),
rating varchar(20),
returned varchar(10),
totalprice int
);
show tables;
select * from blinkitsales;
 -- how many orders are there?
 select count(*) as total_orders
 from blinkitsales;
 -- How mny countries are there?
 select distinct country from blinkitsales;
 -- total revenue 
 select sum(totalprice) from blinkitsales;
 -- which city has highest sales
 select city , sum(totalprice) as totalsales from blinkitsales
 group by city
 order by totalsales desc
 limit 1;
 -- which category sales most
 select category , sum(qty) from blinkitsales
 group by category
 order by sum(qty) desc;
 -- which payment method has highest revenue
 select payment, sum(totalprice) as Price from blinkitsales
 group by payment
 order by Price desc
 limit 1;
 -- show orders only from india 
 select * from blinkitsales where country= 'india';
 -- show payment through card
 select * from blinkitsales where payment='card';
 -- ========================================================
 -- show orders from india where payment method is upi
 select * from blinkitsales where country = 'india' and payment='upi';
 -- show any onr condition is true
 select * from blinkitsales where country ='usa' or country= 'india';
 -- show product where qty between 2 and 5
 select product, qty from blinkitsales 
 where qty between 2 and 10;
 -- select cities that start with new
 select * from blinkitsales where city like 'new%';
 -- in condition
 select * from blinkitsales where country in ('india', 'USA', 'canada');