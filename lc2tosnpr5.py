import pymongo
from pymongo import MongoClient

def insert_document():
    # Connect to MongoDB (assuming it's running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create or access a database
    database_name = 'sample_db'
    db = client[database_name]
    
    # Create or access a collection
    collection_name = 'sample_collection'
    collection = db[collection_name]
    
    # Document to insert
    document = {
        'name': 'John Doe',
        'email': 'john.doe@example.com',
        'age': 30,
        'city': 'New York',
        'date_created': '2023-01-01'
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f'Document inserted with ID: {result.inserted_id}')
    
    # Close the connection
    client.close()

if __name__ == '__main__':
    insert_document()
