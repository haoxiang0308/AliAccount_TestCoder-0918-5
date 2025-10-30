import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters - update these with your actual database details
        connection = psycopg2.connect(
            host="localhost",          # Replace with your host
            database="your_database",  # Replace with your database name
            user="your_username",      # Replace with your username
            password="your_password"   # Replace with your password
        )
        
        print("Successfully connected to PostgreSQL!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def test_connection():
    """
    Test the PostgreSQL connection
    """
    conn = connect_to_postgresql()
    if conn:
        try:
            cursor = conn.cursor()
            cursor.execute("SELECT version();")
            db_version = cursor.fetchone()
            print(f"PostgreSQL version: {db_version[0]}")
            
            cursor.close()
            conn.close()
            print("Connection closed.")
            
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            if conn:
                conn.close()

if __name__ == "__main__":
    test_connection()