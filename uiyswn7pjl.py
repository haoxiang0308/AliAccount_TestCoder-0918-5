import requests
import json
import random
import string
import os

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def save_to_random_file():
    """
    Saves this script to a randomly named .py file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, call the API
    call_rest_api()
    
    # Then save this script to a random filename
    save_to_random_file()