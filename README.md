# SQL Business Reports

Relational SQL scripts simulating a service company database (clients, technicians, invoices, payments, and support_tickets) for operational reporting, accounting reconciliation, and data quality audits.

## Repository Structure

- 01_schema.sql - Tables, primary keys, foreign keys, and check constraints.
- 02_seed_data.sql - Realistic sample data (including intentional anomalies for auditing).
- 03_reports_queries.sql - Business reporting queries (JOIN, GROUP BY, HAVING, CASE WHEN, CTEs).
- 04_data_audit.sql - Data integrity checks (partial payments vs. paid status, unassigned tickets, missing resolution hours).