#!/usr/bin/env python3
"""
Script to save a PyMongo insert script to a randomly named .py file
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def get_pymongo_script_content():
    """Return the content of the PyMongo script"""
    return '''#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name"""
    return 'collection_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create a random database name
    db_name = 'test_db_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    db = client[db_name]
    
    # Create a random collection name
    collection_name = generate_random_collection_name()
    collection = db[collection_name]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Database: {db_name}")
    print(f"Collection: {collection_name}")
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_document()
'''

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the script content
    script_content = get_pymongo_script_content()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"PyMongo script saved to: {random_filename}")

if __name__ == "__main__":
    main()