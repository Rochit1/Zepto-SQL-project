select count(*)
from zepto

select *
from
zepto
limit 10
SELECT MAX(sku_id)
FROM zepto
truncate table zepto restart identity

--different categories
select distinct
category
from zepto
order by category

--product in stock vs out of stock
select outofstock, count(sku_id)
from zepto
group by outofstock

--product names present multiple times 
select name, count(sku_id) as "number of SKUs"
from zepto
group by name
having count(sku_id)>1
order by count(sku_id) desc