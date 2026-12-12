import os
import psycopg
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

try:
    # Connect to PostgreSQL
    conn = psycopg.connect(
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT")
    )

    print("Successfully connected to PostgreSQL!")

    # Create a cursor
    cur = conn.cursor()

    # Execute SQL query
    cur.execute("SELECT * FROM users")

    # Retrieve all records
    rows = cur.fetchall()

    # Display results
    for row in rows:
        print(row)

    # Close cursor and connection
    cur.close()
    conn.close()

except Exception as e:
    print("Database connection failed:", e)