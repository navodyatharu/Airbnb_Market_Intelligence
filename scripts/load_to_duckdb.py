import duckdb
import os

# Connect and initialize local analytical file database
con = duckdb.connect(database='data/airbnb_analytics.duckdb')

print("Reading and parsing structured CSV metrics safely into DuckDB tables...")

# Generate structured SQL tables using explicit CSV parser parameters
con.execute("""
    CREATE OR REPLACE TABLE fact_listings AS 
    SELECT * FROM read_csv('data/processed/fact_listings.csv', header=True, quote='"', escape='"');
""")

con.execute("""
    CREATE OR REPLACE TABLE dim_host AS 
    SELECT * FROM read_csv('data/processed/dim_host.csv', header=True, quote='"', escape='"');
""")

con.execute("""
    CREATE OR REPLACE TABLE dim_neighborhood AS 
    SELECT * FROM read_csv('data/processed/dim_neighborhood.csv', header=True, quote='"', escape='"');
""")

con.execute("""
    CREATE OR REPLACE TABLE dim_date AS 
    SELECT * FROM read_csv('data/processed/dim_date.csv', header=True, quote='"', escape='"');
""")

print("DuckDB Tables Population: Complete!\n")

# Using con.sql() allows us to use .show() cleanly for terminal reporting

print("--- Query 1: Average price by city ---")
con.sql("SELECT city, ROUND(AVG(price), 2) as avg_price FROM fact_listings GROUP BY city;").show()

print("--- Query 2: Top neighborhoods by price (Top 5) ---")
con.sql("SELECT city, neighbourhood, ROUND(AVG(price), 2) as avg_price FROM fact_listings GROUP BY city, neighbourhood ORDER BY avg_price DESC LIMIT 5;").show()

print("--- Query 3: Total estimated revenue by city ---")
con.sql("SELECT city, ROUND(SUM(estimated_revenue), 2) as total_revenue FROM fact_listings GROUP BY city;").show()

print("--- Query 4: Superhost performance metrics ---")
con.sql("""
    SELECT h.host_is_superhost, ROUND(AVG(f.price), 2) as avg_price, ROUND(AVG(f.occupancy_rate), 4) as avg_occupancy 
    FROM fact_listings f 
    JOIN dim_host h ON f.host_id = h.host_id 
    WHERE h.host_is_superhost IS NOT NULL
    GROUP BY h.host_is_superhost;
""").show()

print("--- Query 5: Average occupancy by city ---")
con.sql("SELECT city, ROUND(AVG(occupancy_rate), 4) as avg_occupancy FROM fact_listings GROUP BY city;").show()

con.close()