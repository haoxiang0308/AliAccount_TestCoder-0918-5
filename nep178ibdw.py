import pymongo
import random
import string
from datetime import datetime

def create_document():
    """Create a sample document"""
    document = {
        "name": "Jane Smith",
        "age": 25,
        "email": "jane.smith@example.com",
        "city": "San Francisco",
        "timestamp": datetime.utcnow(),
        "status": "active",
        "random_id": "nep178ibdw.py"
    }
    return document

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    document = create_document()
    print("Sample document created:", document)
    
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=3000)
        client.admin.command('ping')
        
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        client.close()
        return result.inserted_id
        
    except Exception as e:
        print(f"Connection error (document not inserted): {e}")
        return None

if __name__ == "__main__":
    insert_document()
