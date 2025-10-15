import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query.
    This is a template script that can be customized for specific queries.
    """
    
    # Database connection parameters - these should be configured based on your setup
    config = {
        'user': 'your_username',
        'password': 'your_password',
        'host': 'localhost',  # or your MySQL server address
        'database': 'your_database',
        'raise_on_warnings': True
    }
    
    try:
        # Establish connection
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor
            cursor = connection.cursor()
            
            # Execute SELECT query - modify this query as needed
            query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(query)
            
            # Fetch results
            records = cursor.fetchall()
            
            # Print results
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """Generate a random filename for the Python script"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    execute_mysql_select()