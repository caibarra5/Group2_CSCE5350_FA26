-- a customer should have access to these customer related tables
select *
from customer;

select *
from customer_order;

select *
from customer_shipment;

select *
from customer_visit;

select *
from product;

select *
from customer
where customer_id = 2;

-- customer should not have access to these tables
select *
from freight_carrier;

update customer
set address = '999 test street'
where customer_id = 1;