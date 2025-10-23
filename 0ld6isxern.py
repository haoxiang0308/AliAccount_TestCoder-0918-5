import pymongo
import random
import string
import sys
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        # Using a timeout to avoid hanging if MongoDB is not available
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=5000)
        
        # Test the connection
        client.admin.command('ping')
        
        # Create/access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "created_at": pymongo.MongoClient().server_info()['localTime'] if client else None
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except pymongo.errors.ServerSelectionTimeoutError:
        print("MongoDB server not available. Document not inserted.")
        return None
    except Exception as e:
        print(f"Error inserting document: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file"""
    # Get the content of this script
    script_path = os.path.abspath(__file__)
    with open(script_path, 'r') as f:
        script_content = f.read()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the random file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert a document (will fail gracefully if MongoDB is not available)
    doc_id = insert_document()
    
    # Save this script to a randomly named file
    random_file = save_script_to_random_file()
    
    print("Script execution completed successfully.")