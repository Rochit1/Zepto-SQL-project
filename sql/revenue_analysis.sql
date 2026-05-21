-- ============================================
-- SECTION 1: REVENUE ANALYSIS
-- ============================================



--Estimated revenue potential by category
select category, sum(discountedsellingprince*quantity) as total_revenue
from zepto
group by category
order by total_revenue DESC


--Which categories contribute most to estimated platform revenue?
select category, sum(discountedsellingprince*quantity) as total_revenue
from zepto
group by category
order by total_revenue DESC
limit 5