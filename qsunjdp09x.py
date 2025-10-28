import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assumes MongoDB is running locally)
client = MongoClient('mongodb://localhost:27017/')

# Create or connect to a database
db = client['sample_database']

# Create or connect to a collection
collection = db['sample_collection']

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
