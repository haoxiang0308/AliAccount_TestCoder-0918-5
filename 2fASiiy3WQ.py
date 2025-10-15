import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        connection = psycopg2.connect(
            host="localhost",          # Change this to your host
            database="your_database",  # Change this to your database name
            user="your_username",      # Change this to your username
            password="your_password",  # Change this to your password
            port="5432"               # Default PostgreSQL port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("PostgreSQL database version:", db_version)
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
    print("PostgreSQL connection closed.")

# Example usage
if __name__ == "__main__":
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        # Perform database operations here
        print("Successfully connected to PostgreSQL!")
        
        # Close the connection
        close_connection(conn, cur)
    else:
        print("Failed to connect to PostgreSQL.")