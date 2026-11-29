create view item_associated_parties_view as
select
    i.item_id,
    p.product_id,
    p.name as product_name,
    w.wholesaler_id,
    w.wholesaler_name,
    t.truck_id,
    spc.company_id as small_parcel_carrier_id,
    spc.company_name as small_parcel_carrier_name,
    c.customer_id,
    c.name as customer_name
from item as i
join product as p
    on p.product_id = i.product_id
join purchase_order as po
    on po.order_id = i.purchase_order_id
join wholesaler as w
    on w.wholesaler_id = po.wholesaler_id
left join wholesaler_shipment as ws
    on ws.order_id = po.order_id
left join truck as t
    on t.truck_id = ws.truck_id
left join customer_shipment as cs
    on cs.shipment_id = i.customer_shipment_id
left join small_parcel_vehicle as spv
    on spv.vehicle_id = cs.carrier_vehicle_id
left join small_parcel_carrier as spc
    on spc.company_id = spv.company_id
left join customer as c
    on c.customer_id = cs.customer_id;

create view item_inventory_location_view as
select
    i.item_id,
    i.product_id,
    p.name as product_name,
    i.status,
    i.warehouse_id,
    w.location_address as warehouse_address,
    i.shop_id,
    s.location_address as shop_address
from item as i
join product as p
    on p.product_id = i.product_id
left join warehouse as w
    on w.warehouse_id = i.warehouse_id
left join shop as s
    on s.shop_id = i.shop_id;