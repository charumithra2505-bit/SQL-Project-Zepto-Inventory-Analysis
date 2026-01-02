DROP TABLE zepto_product;
USE zepto;
CREATE TABLE zepto_product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp DECIMAL(8,2),
    discountpercentage DECIMAL(5,2),
    availablequantity INT,
    discountedsellingprice DECIMAL(8,2),
    weightingrams int,
    outofstock varchar(10),
    quantity INT
);
select * from zepto_product;
ALTER TABLE zepto_product
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY FIRST;
select * from zepto_product
;

select 
	distinct category 
from 
	zepto_product
order by category;    

-- product in stock and out of stock
select outofstock,count(id) as count
from zepto_product
group by outofstock;

-- product name present multiple times
select name,count(id) as repeated_times
from zepto_product
group by name
having count(id)>1
order by count(id) desc;

-- data cleaning
-- product with price zero 
select *
from zepto_product
where mrp = 0;
-- to delete that row 
DELETE FROM zepto_product
WHERE mrp = 0
LIMIT 1000;

update zepto_product
set mrp=mrp/100.0,
discountedsellingprice=discountedsellingprice/100.0
limit 1000;

--                  business insights
use zepto;
select * from zepto_product
limit 10;
-- Q1. Find the top 10 best-value products based on the discount percentage.
select  name ,max(discountpercentage) as max_discount
from zepto_product
group by name
order by max(discountpercentage) desc
limit 10;
--                            or
select distinct name ,mrp,discountpercentage
from zepto_product
order by discountpercentage desc
limit 10;

-- Q2.What are the Products with High MRP but Out of Stock
select name,mrp
from zepto_product
where mrp > 100 and outofstock = 'TRUE'
order by mrp desc;
-- Q3.Calculate Estimated Revenue for each category
select category,sum(discountedsellingprice*availablequantity) as total_revenue
from zepto_product
group by  category
order by total_revenue desc;
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.

select distinct name,mrp,discountpercentage
from zepto_product
where mrp>500 and discountpercentage<10
order by mrp,discountpercentage ;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category,round(avg(discountpercentage),2)average_discount
from zepto_product
group by category
order by average_discount
limit 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.

select distinct name,weightingrams,discountedsellingprice,round(discountedsellingprice/weightingrams,2) as price_per_gram
from zepto_product
where weightingrams >= 100
order by price_per_gram desc;

-- Q7.Group the products into categories like Low, Medium, Bulk.

select distinct name,weightingrams,
case when weightingrams <1000 then 'low'
	 when weightingrams < 5000 then 'medium'
     else 'bulk'
     end as weight_category
from zepto_product;     

-- Q8.What is the Total Inventory Weight Per Category
select category,sum(weightingrams * availablequantity)as total_weight
from zepto_product
group by category
order by total_weight;





