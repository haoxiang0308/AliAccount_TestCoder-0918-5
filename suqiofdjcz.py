
import psycopg2

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Note: You'll need to update the connection parameters with your actual database details
    """
    try:
        # Connection parameters - update these with your actual database details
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
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL database: {error}")
        return False

if __name__ == "__main__":
    connect_to_postgres()
