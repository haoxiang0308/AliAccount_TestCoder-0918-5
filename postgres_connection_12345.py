import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnection:
    """
    A class to handle PostgreSQL connections using psycopg2
    """
    
    def __init__(self, host: str = "localhost", database: str = "postgres", 
                 user: str = "postgres", password: str = "", port: int = 5432):
        """
        Initialize the connection parameters
        
        Args:
            host: PostgreSQL server host
            database: Database name
            user: Username
            password: Password
            port: Port number (default 5432)
        """
        self.host = host
        self.database = database
        self.user = user
        self.password = password
        self.port = port
        self.connection = None
        self.cursor = None
    
    def connect(self) -> bool:
        """
        Establish connection to PostgreSQL database
        
        Returns:
            bool: True if connection successful, False otherwise
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password,
                port=self.port
            )
            self.cursor = self.connection.cursor()
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
    
    def execute_query(self, query: str, params: Optional[tuple] = None):
        """
        Execute a SELECT query
        
        Args:
            query: SQL query to execute
            params: Parameters for the query (optional)
            
        Returns:
            List of tuples containing query results
        """
        try:
            if params:
                self.cursor.execute(query, params)
            else:
                self.cursor.execute(query)
            return self.cursor.fetchall()
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_command(self, command: str, params: Optional[tuple] = None) -> bool:
        """
        Execute an INSERT, UPDATE, or DELETE command
        
        Args:
            command: SQL command to execute
            params: Parameters for the command (optional)
            
        Returns:
            bool: True if command executed successfully, False otherwise
        """
        try:
            if params:
                self.cursor.execute(command, params)
            else:
                self.cursor.execute(command)
            self.connection.commit()
            return True
        except psycopg2.Error as e:
            print(f"Error executing command: {e}")
            self.connection.rollback()
            return False
    
    def close_connection(self):
        """
        Close the database connection
        """
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
        print("PostgreSQL connection closed")


# Example usage
if __name__ == "__main__":
    # You can set environment variables for security
    # Or pass the credentials directly (not recommended for production)
    db = PostgreSQLConnection(
        host=os.getenv("DB_HOST", "localhost"),
        database=os.getenv("DB_NAME", "postgres"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD", ""),
        port=int(os.getenv("DB_PORT", 5432))
    )
    
    if db.connect():
        # Example: Create a table
        create_table_query = """
        CREATE TABLE IF NOT EXISTS example_table (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(100) UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """
        db.execute_command(create_table_query)
        
        # Example: Insert data
        insert_query = "INSERT INTO example_table (name, email) VALUES (%s, %s);"
        db.execute_command(insert_query, ("John Doe", "john@example.com"))
        
        # Example: Query data
        select_query = "SELECT * FROM example_table;"
        results = db.execute_query(select_query)
        if results:
            print("Data from table:")
            for row in results:
                print(row)
        
        db.close_connection()