import pymongo
import random
import string

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access database
        db = client["sample_db"]
        
        # Create or access collection
        collection = db["sample_collection"]
        
        # Document to insert - with random data
        sample_document = {
            "name": "Random User " + ''.join(random.choices(string.ascii_letters, k=5)),
            "age": random.randint(18, 65),
            "email": "user_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + "@example.com",
            "city": random.choice(["New York", "San Francisco", "Los Angeles", "Chicago", "Miami"]),
            "created_at": str(pymongo.datetime.datetime.now())
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    if inserted_id:
        print("Successfully inserted document into MongoDB")
    else:
        print("Failed to insert document, possibly due to MongoDB connection issues")
