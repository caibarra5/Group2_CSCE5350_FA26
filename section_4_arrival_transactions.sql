-- This transaction simulates the arrival of a shipment from a wholesaler truck to a warehouse
begin;

insert into purchase_order (
    order_id, date_order_placed, status, wholesaler_id,
    warehouse_id, amount_paid
) values (
    4, '2026-11-10', 'sent', 1, 1, 15.00
);

insert into wholesaler_shipment (
    shipment_id, order_id, status, wholesaler_id,
    warehouse_id, pickup_address, truck_id
) values (
    4, 4, 'sent', 1, 1, '10 wholesaler1 road', 1
);

update purchase_order
set status = 'in transit'
where order_id = 4;

update wholesaler_shipment
set status = 'in transit'
where shipment_id = 4;

update purchase_order
set status = 'arrived',
    delivery_date = '2026-11-14'
where order_id = 4;

update wholesaler_shipment
set status = 'arrived',
    arrival_date = '2026-11-14'
where shipment_id = 4;

insert into item (
    item_id, product_id, purchase_order_id, warehouse_id, status
) values (
    16, 1, 4, 1, 'in stock'
);

rollback;

-- This transaction simulates the arrival of a shipment to a customer from a small parcel carrier
begin;

insert into customer_order (
    order_id, date_order_placed, status, warehouse_id, customer_id
) values (
    4, '2026-11-16', 'reserved', 1, 1
);

insert into customer_shipment (
    shipment_id, customer_order_id, customer_id,
    carrier_vehicle_id, warehouse_id
) values (
    4, 4, 1, 1, 1
);

update item
set status = 'shipped',
    warehouse_id = null,
    customer_shipment_id = 4
where item_id = 16;

update customer_order
set status = 'shipped'
where order_id = 4;

update customer_order
set status = 'in transit'
where order_id = 4;

update item
set status = 'sold'
where item_id = 16;

update customer_order
set status = 'delivered',
    delivery_date = '2026-11-18'
where order_id = 4;

rollback;