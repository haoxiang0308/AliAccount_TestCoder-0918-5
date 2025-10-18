import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access database
db = client["sample_db"]

# Create/access collection
collection = db["sample_collection"]

# Document to insert
document = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 25,
    "city": "San Francisco",
    "created_at": "2023-01-01"
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
