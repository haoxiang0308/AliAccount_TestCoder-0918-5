from fastapi import FastAPI
import uvicorn
import random
import string

app = FastAPI()

@app.post("/data")
async def receive_post_data(item: dict):
    """
    Accepts a POST request with JSON data and returns a confirmation
    """
    # Process the received data here
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    
    # Simulate saving the data
    print(f"Received data with ID: {random_id}")
    print(f"Data content: {item}")
    
    return {
        "message": "Data received successfully",
        "id": random_id,
        "received_data": item
    }

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)