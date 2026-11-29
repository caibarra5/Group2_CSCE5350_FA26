
-- Create the purchase order.
insert into purchase_order (
    order_id, date_order_placed, status, wholesaler_id,
    warehouse_id, amount_paid
) values (
    4, '2026-11-10', 'sent', 1, 1, 15.00
);

-- Create the wholesaler shipment.
insert into wholesaler_shipment (
    shipment_id, order_id, status, wholesaler_id,
    warehouse_id, pickup_address, truck_id
) values (
    4, 4, 'sent', 1, 1, '10 wholesaler1 road', 1
);

-- Transport the shipment.
update purchase_order
set status = 'in transit'
where order_id = 4;

update wholesaler_shipment
set status = 'in transit'
where shipment_id = 4;

-- Transaction 1: This transaction simulates the arrival of a shipment
-- from a wholesaler truck to a warehouse.

begin;

-- Record the arrival of the shipment.
update purchase_order
set status = 'arrived',
    delivery_date = '2026-11-14'
where order_id = 4;

update wholesaler_shipment
set status = 'arrived',
    arrival_date = '2026-11-14'
where shipment_id = 4;

-- Add the item to the warehouse.
insert into item (
    item_id, product_id, purchase_order_id, warehouse_id, status
) values (
    16, 1, 4, 1, 'in warehouse'
);

-- Verify the resulting records.
select * from purchase_order where order_id = 4;
select * from wholesaler_shipment where shipment_id = 4;
select * from item where item_id = 16;

rollback;

-------------------------------------------------------------------------------------------------------------------

-- Identify and reserve an existing item in the warehouse.
update item
set status = 'reserved'
where item_id = 8
    and status = 'in warehouse'
    and warehouse_id = 1;

-- Create the customer order.
insert into customer_order (
    order_id, date_order_placed, status, warehouse_id, customer_id
) values (
    4, '2026-11-16', 'reserved', 1, 1
);

-- Create the customer shipment.
insert into customer_shipment (
    shipment_id, customer_order_id, customer_id,
    carrier_vehicle_id, warehouse_id
) values (
    4, 4, 1, 1, 1
);

-- Associate the item with the customer shipment.
update item
set customer_shipment_id = 4
where item_id = 8;

-- Hand the item over to the small parcel carrier.
update item
set status = 'shipped',
    warehouse_id = null
where item_id = 8;

update customer_order
set status = 'shipped'
where order_id = 4;

-- Transport the item.
update item
set status = 'in transit'
where item_id = 8;

update customer_order
set status = 'in transit'
where order_id = 4;

-- Transaction 2: This transaction simulates the arrival of a shipment
-- to a customer from a small parcel carrier.

begin;

-- Deliver the item to the customer.
update item
set status = 'sold'
where item_id = 8;

update customer_order
set status = 'delivered',
    delivery_date = '2026-11-18'
where order_id = 4;

-- Verify the resulting records.
select * from item where item_id = 8;
select * from customer_order where order_id = 4;
select * from customer_shipment where shipment_id = 4;

rollback;