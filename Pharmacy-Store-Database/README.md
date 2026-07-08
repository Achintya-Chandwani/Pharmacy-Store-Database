# Pharmacy Store Database Management System

A normalized PostgreSQL database project for a multi-pharmacy medicine retail network (**MediCare Pharmacy Network**). This project was built as a DBMS course submission and covers schema design, sample data population, and query writing over a 10-table relational schema.

## 📌 Project Overview

The database models a pharmacy chain that manages medicines, suppliers, customer orders, prescriptions, and inventory batches across multiple pharmacy branches. See [`docs/Project_Scenario.pdf`](docs/Project_Scenario.pdf) for the full problem statement.

## 🗂️ Repository Structure

```
Pharmacy-Store-Database/
├── README.md
├── .gitignore
├── docs/
│   ├── Project_Scenario.pdf      # Problem statement / requirements
│   ├── ER_Diagram.pdf            # Entity-Relationship diagram
│   └── Relational_Schema.pdf     # Relational schema mapping
└── sql/
    ├── 01_schema_ddl.sql         # Table definitions (DDL)
    ├── 02_sample_data_inserts.sql # Sample data (DML - INSERT)
    └── 03_select_queries.sql     # Retrieval queries (SELECT)
```

## 🧩 Database Schema

The schema consists of 10 core tables:

| Table | Description |
|---|---|
| `Pharmacy` | Pharmacy branch details |
| `Medicine` | Medicine catalog |
| `Supplier` | Medicine suppliers |
| `Customer` | Registered customers |
| `Orders` | Customer orders |
| `Prescription` | Doctor prescriptions linked to customers |
| `Batch` | Inventory batches (stock, expiry, purchase price) |
| `Order_Item` | Line items within an order |
| `Supplier_Medicine` | Which suppliers supply which medicines |
| `Review` | Customer reviews/ratings for medicines |

Full diagrams are available in the `docs/` folder.

## ⚙️ Tech Stack

- **Database:** PostgreSQL
- **Language:** SQL (DDL, DML, DQL)

## 🚀 How to Run

1. Install PostgreSQL and open `psql` or a GUI client like pgAdmin.
2. Create a database:
   ```sql
   CREATE DATABASE pharmacy_store;
   ```
3. Connect to it and run the schema:
   ```bash
   psql -d pharmacy_store -f sql/01_schema_ddl.sql
   ```
4. Load sample data:
   ```bash
   psql -d pharmacy_store -f sql/02_sample_data_inserts.sql
   ```
5. Run the queries in `sql/03_select_queries.sql` to explore the data.

## 📄 License

This project is for academic purposes.
