#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def fetch_api_data():
    """Fetch data from a public REST API."""
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while making API request: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the content of this script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Fetching data from REST API...")
    api_data = fetch_api_data()
    
    if api_data:
        print("\nSaving this script to a randomly named .py file...")
        random_file = save_script_to_random_file()
        print(f"Completed! API data retrieved and script saved as {random_file}")
    else:
        print("Failed to retrieve API data.")