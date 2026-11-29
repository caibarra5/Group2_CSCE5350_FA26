-- this is the group role for all customer users
create role customer_user nologin;

-- this is one demo customer
create role customer_demo login password 'customer_pass_123';

grant customer_user to customer_demo;

grant usage on schema public to customer_user;

grant select on
    public.customer,
    public.customer_order,
    public.customer_shipment,
    public.customer_visit,
    public.product
to customer_user;

alter table public.customer enable row level security;
alter table public.customer_order enable row level security;
alter table public.customer_shipment enable row level security;
alter table public.customer_visit enable row level security;

create policy customer_can_read_own_record
on public.customer
for select
to customer_user
using (customer_id = 1);

create policy customer_can_read_own_orders
on public.customer_order
for select
to customer_user
using (customer_id = 1);

create policy customer_can_read_own_shipments
on public.customer_shipment
for select
to customer_user
using (customer_id = 1);

create policy customer_can_read_own_visits
on public.customer_visit
for select
to customer_user
using (customer_id = 1);