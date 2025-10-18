import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_document():
    """Create a sample document that would be inserted to MongoDB"""
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "city": "New York",
        "timestamp": datetime.utcnow(),
        "status": "active"
    }
    return document

def insert_document():
    """Connect to MongoDB and insert a sample document (with error handling for when MongoDB isn't available)"""
    document = create_document()
    
    print("Document to insert:", document)
    
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=3000)  # 3 second timeout
        
        # Test the connection
        client.admin.command('ping')
        
        # Create/use a database
        db = client["sample_db"]
        
        # Create/use a collection
        collection = db["sample_collection"]
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Could not connect to MongoDB. Please ensure MongoDB is running locally.")
        print("However, the document would have been inserted if MongoDB was available.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_script_to_random_file():
    """Save a simplified version of the script to a randomly named Python file"""
    random_filename = generate_random_filename()
    
    script_content = f'''import pymongo
import random
import string
from datetime import datetime

def create_document():
    """Create a sample document"""
    document = {{
        "name": "Jane Smith",
        "age": 25,
        "email": "jane.smith@example.com",
        "city": "San Francisco",
        "timestamp": datetime.utcnow(),
        "status": "active",
        "random_id": "{random_filename}"
    }}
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
        print(f"Document inserted with ID: {{result.inserted_id}}")
        
        client.close()
        return result.inserted_id
        
    except Exception as e:
        print(f"Connection error (document not inserted): {{e}}")
        return None

if __name__ == "__main__":
    insert_document()
'''
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Create and potentially insert a document
    doc_id = insert_document()
    
    # Save a simplified version of the script to a randomly named file
    random_file = save_script_to_random_file()
    print(f"Created random file: {random_file}")