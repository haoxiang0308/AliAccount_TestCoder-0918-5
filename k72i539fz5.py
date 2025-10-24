#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script fetches data from a public API and prints the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Call a REST API and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def main():
    # Using a public API for demonstration (JSONPlaceholder)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Calling REST API...")
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to get data from API")

if __name__ == "__main__":
    main()
