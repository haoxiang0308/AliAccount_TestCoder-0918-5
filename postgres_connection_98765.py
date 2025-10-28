import psycopg2
from psycopg2 import sql
import sys
import os

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        # These can be modified based on your PostgreSQL setup
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'postgres'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish the connection
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return False

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    success = connect_to_postgresql()
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
        sys.exit(1)