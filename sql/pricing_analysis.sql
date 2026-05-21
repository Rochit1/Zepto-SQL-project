-- ============================================
-- SECTION 1: PRICING ANALYSIS
-- ============================================



--Which categories are positioned as premium vs budget?
--BUDGET (price less than Rs.100)
-- MID-RANGE (price between Rs. 100 and 500)
--PREMIUM (price more than Rs. 500)
select category,
CASE
    when discountedsellingprince<100 then 'Budget'
    when discountedsellingprince>100 and discountedsellingprince<500 then 'Mid-range'
    else 'premium'
    end as price_segment,
    count(*) as total_products
from zepto
group by category, price_segment
order by total_products DESC


--Which categories have the highest average selling price?
select category,round(avg(discountedsellingprince),2) as average_SP
from zepto
group by category
order by average_SP desc


--Top products offering highest customer savings
select name,  discountedsellingprince, round((discountedsellingprince/weightingrams),2) as price_per_gram
from zepto
where weightingrams>=100
order by price_per_gram desc
limit 5


--Which categories are providing best average price efficiency per gram?
select category, round(avg(discountedsellingprince/weightingrams),2) as price_per_gram
from zepto
where weightingrams>=100
group by category
order by price_per_gram desc
limit 5