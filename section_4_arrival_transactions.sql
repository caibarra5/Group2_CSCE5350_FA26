-- This transaction simulates the fulfillment of a customer order
begin;

-- Identify the available item
select *
from item
where item_id = 16
    and warehouse_id = 1
    and status = 'in stock';

-- Create the customer order
insert into customer_order (
    order_id, date_order_placed, status, warehouse_id, customer_id
) values (
    4, '2026-11-16', 'reserved', 1, 1
);

-- Reserve the item
update item
set status = 'reserved'
where item_id = 16
    and status = 'in stock';

-- Create the customer shipment
insert into customer_shipment (
    shipment_id, customer_order_id, customer_id,
    carrier_vehicle_id, warehouse_id
) values (
    4, 4, 1, 1, 1
);

-- Associate the item with the shipment
update item
set customer_shipment_id = 4
where item_id = 16;

-- Hand the item over to the carrier
update item
set status = 'shipped',
    warehouse_id = null
where item_id = 16;

update customer_order
set status = 'shipped'
where order_id = 4;

-- Shipment is in transit
update customer_order
set status = 'in transit'
where order_id = 4;

update item
set status = 'in transit'
where item_id = 16;

-- Deliver the item
update item
set status = 'sold'
where item_id = 16;

update customer_order
set status = 'delivered',
    delivery_date = '2026-11-18'
where order_id = 4;

rollback;