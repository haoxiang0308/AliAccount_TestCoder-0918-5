import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        # Note: Replace these with your actual database credentials
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("PostgreSQL database version:", db_version[0])
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection is closed")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

def execute_query(connection, query):
    """
    Execute a given SQL query on the database connection
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        result = cursor.fetchall()
        cursor.close()
        return result
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        return None

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    success = connect_to_postgresql()
    
    if success:
        print("Successfully connected to PostgreSQL!")
    else:
        print("Failed to connect to PostgreSQL.")
        sys.exit(1)