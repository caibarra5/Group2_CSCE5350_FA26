# Group2_CSCE5350_FA26  
Members: Christopher Ibarra and Salvador Rodriguez  
## Inventory Management System
**Description:** This project acts as a database for a retailer to keep track of inventory, shipments, and customer orders. It is meant to streamline a businesses inventory making it easier and more straightforward for the owners to know where their items are, where it's going, and when it is arriving.  
**Users:** Store Owners, Stock Managers  
This project has the following files:
- **`section_2_schema_ddl.sql`**: Creates all the tables in the database and defines their attributes, primary keys, foreign keys, and other constraints. This file should be executed first.

- **`section_5_sample_data.sql`**: Populates the tables with synthetic data representing products, items, wholesalers, warehouses, shops, customers, orders, and shipments. This file should be executed after creating the tables.

- **`section_3_dml_examples.sql`**: Demonstrates data manipulation operations, including inserting, updating, and deleting records in the database. These queries can be copied and pasted into a query interface like psql in an cli like Powershell. The code in the following files can be ran similarly.

- **`section_3_dql_queries.sql`**: Contains queries that demonstrate how to retrieve useful information from the database, such as items associated with customer orders, shipments, wholesaler prices, and estimated gross profits.

- **`section_3_views.sql`**: Creates two views that simplify retrieving information about individual items, their inventory locations, and the parties associated with them throughout the supply chain. They are called item_associated_parties_view and item_inventory_location_view.

- **`section_3_customer_access_setup.sql`**: Creates customer roles, grants permissions, and implements row-level security policies to restrict the demonstration customer to their own records and permitted tables. This is one example of what we mean in our report by several types of users ( customers, freight carrier company people, wholesaler company people, small parcel carrier people, and retailer people). The other groups can be implemented simliarly if needed.

- **`section_3_customer_access_demo.sql`**: Demonstrates the customer access restrictions by attempting permitted and unauthorized database operations.

- **`section_4_arrival_transactions.sql`**: Demonstrates two multi-step transactions: the arrival of a shipment from a wholesaler to a warehouse and the delivery of an item from a small parcel carrier to a customer.

- **`section_4_and_5_transaction_tests.sql`**: Tests the movement of an item throughout the supply chain, from its purchase from a wholesaler to its sale to a customer. It also tests edge cases involving lost items and uses rollbacks to prevent permanent changes to the database.

## Running the Database Using psql

There are many ways to run these scripts. We used PostgreSQL's command-line interface, `psql`, to interact with the database and execute the SQL scripts. Installation of postgres is required. The admin password is set up in the wizard when installing postgres.

1. Start `psql` from PowerShell using the PostgreSQL admin account:

   `psql -U postgres`

2. Create the database and connect to it:

   `create database supply_chain;`

   `\c supply_chain`

3. Change the current working directory to the project directory:

   `\cd 'path/to/project'`

4. Create the tables and populate them with synthetic data:

   `\i section_2_schema_ddl.sql`

   `\i section_5_sample_data.sql`

5. Execute any of the remaining SQL scripts using `\i` followed by the filename.

### Useful Commands

| Command | Description |
|---|---|
| `\l` | List all databases. |
| `\du` | List all users and roles. |
| `\dn` | List all schemas. |
| `\dt` | List tables. |
| `\d item` | Display the structure of the item table. |
| `\conninfo` | Display current connection information. |
| `select current_user, current_database();` | Display the current user and database. |
| `\c supply_chain customer_demo` | Connect to the database as the demonstration customer. |
| `\! cd` | Display the current working directory on Windows. |
| `\pset pager off` | Disable pagination of results. |
| `\q` | Exit psql. |

To display the contents of every table in the public schema:

```sql
select format('select * from %I.%I;', schemaname, tablename)
from pg_tables
where schemaname = 'public'
order by tablename
\gexec
```

The customer access setup script must be executed before connecting as `customer_demo`.