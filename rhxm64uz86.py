import sqlite3
import random
import string

def create_connection(db_file):
    """Create a database connection to the SQLite database specified by db_file"""
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f'Successfully connected to SQLite database: {db_file}')
    except sqlite3.Error as e:
        print(f'Error connecting to database: {e}')
    return conn

def create_table(conn):
    """Create a sample table in the SQLite database"""
    try:
        sql_create_sample_table = """
        CREATE TABLE IF NOT EXISTS sample_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            age INTEGER,
            email TEXT UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );"""
        
        cursor = conn.cursor()
        cursor.execute(sql_create_sample_table)
        conn.commit()
        print('Table "sample_table" created successfully')
    except sqlite3.Error as e:
        print(f'Error creating table: {e}')

def main():
    # Generate a random database filename
    db_name = 'sample_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Create a database connection
    conn = create_connection(db_name)
    
    if conn is not None:
        # Create the sample table
        create_table(conn)
        
        # Close the connection
        conn.close()
        print(f'Connection to {db_name} closed')
    else:
        print('Error! Cannot create database connection')

if __name__ == '__main__':
    main()