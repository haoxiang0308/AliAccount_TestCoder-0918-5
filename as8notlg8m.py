#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        sys.exit(1)


def test_connection(connection):
    """
    Test the database connection by executing a simple query
    
    Args:
        connection: psycopg2 connection object
    """
    try:
        cursor = connection.cursor()
        
        # Execute a simple query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    # Database connection parameters (these would typically come from environment variables or config)
    DB_HOST = "localhost"  # Change this to your PostgreSQL host
    DB_NAME = "your_database"  # Change this to your database name
    DB_USER = "your_username"  # Change this to your username
    DB_PASSWORD = "your_password"  # Change this to your password
    DB_PORT = 5432  # Default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL...")
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    # Test the connection
    test_connection(conn)
    
    # Close the connection
    if conn:
        conn.close()
        print("PostgreSQL connection closed.")


if __name__ == "__main__":
    main()