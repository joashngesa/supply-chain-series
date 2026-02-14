The notes below answer the questions;
    -What the project is.
    -how to run scripts in order.
    -What is ignored and why.

SUPPLY CHAIN LEARNING PROJECT.
This is a project of a synthetic retail supply chain with data of customers, suppliers, products, orders, warehouses and inventory. The project is using a mock data for learning purposes.(SQlite was used in the scripts)

Order of scripts execution.
1. 001_schema.sql
2. 002_add_customer_phone.sql(customer phone number column is included after designing the schema)
3. 003_add_supplier_country.sql(suppliers country column was included after the schema design)
4. 004_fix_orders_total_amount_constraint.sql(total_amount constraint in orders table needed reinforcement) 
5. 005_seed_data.sql
6. 006_orders_status_constraint_update.sql(Updatead an option of 'delivery' in the check constraint)
7. 007_suppliers_status_constraint_update.sql(updated an option of 'on-hold' in the status column)
8. 008_update_data.sql(Update more data to the database.)

Assumptions.
