drop table if exists zepto;

create table zepto(
product_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER, 
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

select * from zepto;

-- count of rows 
select count(*) from zepto;

select * from zepto limit 10;
-------------------------------------------------
select * from zepto  where 
category is null
or  name is null or  mrp is null or discountPercent is null ;
-------------------------------------------------
select mrp, discountedSellingPrice from zepto;
-- Convert MRP and discountSellingPrice from paise to rupees
update zepto 
set mrp = mrp/100.00, discountedSellingPrice = discountedSellingPrice/100.00;

----------- Business Insights -------------------
--  Q1. Find the top 10 best value products based on discount percentage 

	select distinct name, mrp, discountpercent 
	from zepto
	order by discountpercent desc
	limit 10;

-- Q2. What are the products with high MRP but out of stock
	select distinct name, mrp
	from zepto
	where outofstock = true
	and mrp > 300
	order by mrp desc;

-- Q3. Calculate estimated revenue for each country 
	select category, 
	sum(discountedsellingprice * availablequantity) as total_revenue
	from zepto 
	group by category
	order by total_revenue asc; 

-- Q4.Find all products where MRP is greater than 500 and discount is less than 10%
	select distinct name, mrp, discountpercent
	from zepto 
	where mrp >500 and discountpercent < 10.00
	order by mrp desc, discountpercent desc;

-- Q5. Identity the top 5 categories offering highest average discount percentage

	Select category, ROUND(AVG(discountpercent),2) as avg_discount
	from zepto
	group by category
	order by avg_discount desc
	limit 5;

-- Q6. Find the price per gram for Products above 100g and sort by best value.

	Select distinct name, weightingms, discountedsellingprice,
	  ROUND((discountedsellingprice/weightingms),2) as price_per_gm
	from zepto
	  where weightingms >= 100
	  order by price_per_gm ;

-- Q7. Group the products into categories like low, medium, bulk.

	Select distinct name, mrp, availablequantity,
	           discountedsellingprice,
	case when mrp <= 50 then 'Low Price Item'
	     when mrp between 50 and 100 then 'medium price item'
		 else 'High Price Item'
		 end as mrp_group
	from zepto
	order by mrp asc;
---------------------
	Select distinct name, weightingms,
	case when weightingms < 1000 then 'low'
	     when weightingms between 1000 and 5000 then 'medium'
		 else 'bulk'
	   end as weight_category
	from zepto
	order by weightingms desc;

-- Q8. What is the total inventory weight per category

	Select category, round((sum(availablequantity*weightingms)),2)  
	       as total_inventory_weight
	from zepto
	group by category
	order by total_inventory_weight desc;

-------------------- 
	Select category, sum(availablequantity*weightingms)/1000  
	       as total_inventory_weight
	from zepto
	group by category
	order by total_inventory_weight desc;







