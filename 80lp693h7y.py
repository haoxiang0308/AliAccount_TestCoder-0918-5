#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        # These can be modified based on your PostgreSQL setup
        conn_params = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'postgres'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish the connection
        connection = psycopg2.connect(**conn_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Additional example: List all tables in the current database
        cursor.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        tables = cursor.fetchall()
        print(f"Tables in the database: {[table[0] for table in tables]}")
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None, None
    except Exception as e:
        print(f"Unexpected error: {e}")
        return None, None


def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    try:
        if cursor:
            cursor.close()
        if connection:
            connection.close()
        print("PostgreSQL connection closed successfully.")
    except Exception as e:
        print(f"Error closing connection: {e}")


if __name__ == "__main__":
    # Connect to PostgreSQL
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        # Perform database operations here
        
        # Close the connection
        close_connection(conn, cur)
    else:
        print("Failed to connect to the database.")