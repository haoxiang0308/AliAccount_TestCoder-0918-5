#!/usr/bin/env python3
"""
Script to save the API script to a randomly named .py file
"""

import random
import string
import os

# The content of the API script
api_script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and display the response.
"""

import requests
import json

def call_rest_api():
    # Using JSONPlaceholder as a demo API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        print(f"Making GET request to: {api_url}")
        
        # Make the API call
        response = requests.get(api_url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.HTTPError as http_err:
        print(f"HTTP error occurred: {http_err}")
    except requests.exceptions.ConnectionError as conn_err:
        print(f"Connection error occurred: {conn_err}")
    except requests.exceptions.Timeout as timeout_err:
        print(f"Timeout error occurred: {timeout_err}")
    except requests.exceptions.RequestException as req_err:
        print(f"An error occurred: {req_err}")
    except json.JSONDecodeError as json_err:
        print(f"JSON decode error: {json_err}")
    
    return None

if __name__ == "__main__":
    call_rest_api()
'''

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def save_script_to_random_file():
    """Save the API script to a randomly named .py file"""
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    with open(filepath, 'w') as file:
        file.write(api_script_content)
    
    print(f"API script saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    save_script_to_random_file()