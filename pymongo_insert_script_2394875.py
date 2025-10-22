#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document for insertion."""
    # Create a random ID for the document
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    
    document = {
        "name": f"Sample Document {random_id}",
        "description": "This is a sample document inserted using PyMongo",
        "value": random.randint(1, 100),
        "status": "active",
        "tags": ["sample", "pymongo", "insert"],
        "created_at": "2025-10-23"
    }
    return document

def insert_document():
    """Connect to MongoDB and insert a document."""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access a database (creates it if it doesn't exist)
        db = client['sample_database']
        
        # Access a collection (creates it if it doesn't exist)
        collection = db['sample_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted successfully with ID: {result.inserted_id}")
        
        # Verify the document was inserted by finding it
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    print("Connecting to MongoDB and inserting a document...")
    insert_document()