#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and display the response.
"""
import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder API as an example
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def save_response_to_file(data, filename):
    """Save the API response to a file"""
    try:
        with open(filename, 'w') as f:
            f.write("# API Response Data\n")
            f.write(f"api_response = {json.dumps(data, indent=2)}\n")
        print(f"API response saved to {filename}")
    except Exception as e:
        print(f"Error occurred while saving to file: {e}")

def main():
    print("Calling REST API...")
    api_data = call_rest_api()
    
    if api_data:
        print("API call successful!")
        print(f"Data received: {json.dumps(api_data, indent=2)[:200]}...")  # Print first 200 chars
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Generated random filename: {random_filename}")
        
        # Save the response to the randomly named file
        save_response_to_file(api_data, random_filename)
        
        print(f"Script completed. Response saved to {random_filename}")
    else:
        print("Failed to get API response")

if __name__ == "__main__":
    main()