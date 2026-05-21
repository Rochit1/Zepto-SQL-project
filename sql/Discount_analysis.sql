-- ============================================
-- SECTION 1: DISCOUNT ANALYSIS
-- ============================================



--Which categories rely most heavily on discounts?
select category,
    round(avg(discountpercent),2) as total_discount
from zepto
group by category
order by total_discount desc
limit 5


--Finding products where heavy discounts are applied on already expensive items
--MRP>500
--Discount>20%
select name, category, mrp, discountpercent
from zepto
where mrp>500 and discountpercent>20
order by discountpercent desc


--Do higher discounts correlate with out-of-stock products?
select count(distinct(name)) as heavy_discounted_products,
CASE
    when outofstock= true then 'yes'
    else 'no'
end as correlation
from zepto
where discountpercent>20
group by correlation;