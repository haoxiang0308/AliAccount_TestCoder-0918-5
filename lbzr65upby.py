import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        # These should be replaced with your actual database credentials
        connection_params = {
            'host': 'localhost',      # Database host
            'database': 'your_db',    # Database name
            'user': 'your_user',      # Database user
            'password': 'your_password',  # Database password
            'port': '5432'            # Port number (default is 5432)
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return False

def connect_with_error_handling(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL with parameters passed as arguments
    """
    try:
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute('SELECT version();')
        version = cursor.fetchone()
        print(f"Successfully connected to {database}")
        print(f"Server version: {version[0]}")
        
        # Always close connections
        cursor.close()
        connection.close()
        
        return connection
        
    except psycopg2.OperationalError as e:
        print(f"Operational error (likely connection issue): {e}")
        sys.exit(1)
    except psycopg2.Error as e:
        print(f"PostgreSQL error: {e}")
        sys.exit(1)
    except Exception as e:
        print(f"Unexpected error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    
    # Example usage (replace with your actual database credentials)
    # connect_with_error_handling('localhost', 'mydatabase', 'myuser', 'mypassword')
    
    # Basic connection example
    connect_to_postgresql()