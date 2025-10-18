import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name"""
    return 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def create_sqlite_table():
    """Create a SQLite database and table"""
    # Generate a random database filename
    db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Create a connection to the database (or create it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create a sample table with a few columns
    create_table_query = f"""
    CREATE TABLE {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        age INTEGER,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
    """
    
    cursor.execute(create_table_query)
    
    # Commit the changes and close the connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created successfully!")
    print(f"Table '{table_name}' created with sample columns (id, name, email, age, created_at)")

if __name__ == "__main__":
    create_sqlite_table()