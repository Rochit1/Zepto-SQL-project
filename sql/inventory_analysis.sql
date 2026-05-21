-- ============================================
-- SECTION 1: INVENTORY ANALYSIS
-- ============================================



--Which categories dominate Zepto's inventory?
select category, count(*) as total_products
from zepto
group by category
order by total_products DESC
limit 10


--What is the total inventory weight by category?
select category, count(*) as total_products,
    sum(weightingrams*quantity) as total_weight
from zepto
group by category
order by total_weight DESC


--Which categories contain the widest variety of products?
select category, sum(quantity) as total_inventory
from zepto
group by category
order by total_inventory desc


--Which expernsive products are frequently unavailable?
select distinct name, mrp
from zepto
where outofstock=true and mrp>300
order by mrp desc


--Which categories have highest out-of-stock ratio?
SELECT 
    category,
    COUNT(*) AS total_products,
    count(case when outofstock then 1 end) as out_of_stock_products,
    round(count(case when outofstock then 1 end)::numeric /count(*)*100,2) as out_of_stock_ratio   
FROM zepto
GROUP BY category
ORDER BY out_of_stock_ratio DESC
LIMIT 10;


