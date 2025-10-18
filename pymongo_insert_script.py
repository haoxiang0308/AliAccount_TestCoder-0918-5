import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": pymongo.MongoClient().server_info()['ok'] if client.admin.command('ping')['ok'] == 1.0 else "N/A"
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_py_file():
    """Create a Python file with PyMongo code"""
    random_filename = generate_random_filename()
    
    # PyMongo code to write to the random file
    pymongo_code = '''import pymongo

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
'''
    
    with open(random_filename, 'w') as file:
        file.write(pymongo_code)
    
    print(f"PyMongo script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Inserting document into MongoDB...")
    doc_id = insert_document()
    
    print("\nCreating random Python file with PyMongo code...")
    random_file = create_random_py_file()