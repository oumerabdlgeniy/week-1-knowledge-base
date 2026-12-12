# Knowledge Base / Support Docs API

## Project Overview

The Knowledge Base / Support Docs API is a database project designed to organize and manage support documents.

The system allows users to create documents, organize them into categories, and assign tags to make searching and managing information easier.

This project focuses on database design, PostgreSQL, raw SQL queries, database relationships, and Python database connectivity.
## Entity Relationship Diagram (ERD)

![Knowledge Base Database ERD](docs/erd.png)
## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Backend programming language |
| PostgreSQL | Relational database management system |
| SQL | Creating tables and managing data |
| Psycopg | Connecting Python to PostgreSQL |
| python-dotenv | Loading environment variables |
| VS Code | Code editor |
| Git and GitHub | Version control and project hosting |
## Project Structure

```text
week-1-knowledge-base/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
│
├── scripts/
│   └── connect_db.py
│
├── docs/
│   ├── erd.md
│   └── erd.png
│
├── .env
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```
## Database Setup

This project uses PostgreSQL as its database management system.

### 1. Create the Database

Create a database named:

```sql
CREATE DATABASE knowledge_base_db;
```

### 2. Create Database Tables

Execute the `schema.sql` file to create the five database tables:

```sql
\i 'database/schema.sql'
```

### 3. Insert Sample Data

Execute the `seed.sql` file to insert sample records:

```sql
\i 'database/seed.sql'
```

### 4. Execute SQL Queries

Execute the `queries.sql` file to perform database queries and retrieve analytical results:

```sql
\i 'database/queries.sql'
```

### 5. Create Database Indexes

Execute the `indexes.sql` file to create and analyze database indexes:

```sql
\i 'database/indexes.sql'
```
## Installation and Configuration

### 1. Clone the Repository

```bash
git clone <your-github-repository-url>
```

### 2. Navigate to the Project Directory

```bash
cd week-1-knowledge-base
```

### 3. Create and Activate a Virtual Environment

```bash
python -m venv .venv
```

On Windows:

```bash
.venv\Scripts\activate
```

### 4. Install Dependencies

```bash
pip install -r requirements.txt
```

### 5. Configure Environment Variables

Create a `.env` file in the project root and add your PostgreSQL connection details:

```env
DB_NAME=knowledge_base_db
DB_USER=postgres
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=5432
```

Replace `your_password` with your actual PostgreSQL password.

**Note:** Never upload your `.env` file or database password to GitHub.
## Running the Python Script

The `connect_db.py` script connects Python to the PostgreSQL database, executes an SQL query, retrieves records from the `users` table, and displays the results.

Run the following command from the project root directory:

```bash
python scripts/connect_db.py
```

If the connection is successful, the script displays:

```text
Successfully connected to PostgreSQL!
```

It then displays the records retrieved from the `users` table.

The script also handles database connection errors using exception handling and closes the cursor and database connection after execution.