--products with price = 0
select *
from zepto
where mrp=0 or discountedsellingprince=0

delete from zepto
where mrp=0

--convert mrp from paise to rupees
update zepto
set mrp=mrp/100,
discountedsellingprince=discountedsellingprince/100

select *
from zepto
limit 10