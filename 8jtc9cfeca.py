import pymongo

# Connect to MongoDB (assuming it's running locally)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["sample_database"]

# Create or connect to a collection
collection = db["sample_collection"]

# Create a document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York"
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
found_document = collection.find_one({"name": "John Doe"})
print(f"Found document: {found_document}")

# Close the connection
client.close()
