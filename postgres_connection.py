import psycopg2
from psycopg2 import sql

def connect_to_postgres():
    """
    Connect to PostgreSQL database
    """
    try:
        # Connection parameters - update these with your database details
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database. Version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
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

if __name__ == "__main__":
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        # Perform database operations here
        # For example, list all tables:
        cur.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        tables = cur.fetchall()
        print("Tables in the database:")
        for table in tables:
            print(f"  - {table[0]}")
        
        close_connection(conn, cur)