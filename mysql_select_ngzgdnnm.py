import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables if a .env file exists
load_dotenv()

def execute_select_query():
    """
    Executes a SELECT query on a MySQL database
    """
    connection = None
    try:
        # Database connection parameters
        # These can be configured via environment variables or directly in the code
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'your_database_name'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            
            # Execute the SELECT query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            print("\nRecords:")
            for row in records:
                print(row)
                
            return records
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None
        
    finally:
        # Close the connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def execute_custom_select_query(query, params=None):
    """
    Executes a custom SELECT query on a MySQL database with optional parameters
    
    Args:
        query (str): The SELECT query to execute
        params (tuple, optional): Parameters for the query
    
    Returns:
        list: Query results
    """
    connection = None
    try:
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'your_database_name'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            cursor = connection.cursor()
            cursor.execute(query, params or ())
            
            records = cursor.fetchall()
            column_names = [desc[0] for desc in cursor.description]
            
            print(f"Column names: {column_names}")
            print(f"Total number of rows: {cursor.rowcount}")
            print("\nRecords:")
            for row in records:
                print(row)
                
            return records
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None
        
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    print("Executing default SELECT query...")
    execute_select_query()
    
    print("\n" + "="*50 + "\n")
    
    # Example of executing a custom query
    # Uncomment the following lines to test with a custom query
    # custom_query = "SELECT * FROM your_table_name WHERE id = %s;"
    # execute_custom_select_query(custom_query, (1,))