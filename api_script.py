import requests
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    try:
        # Example API - JSONPlaceholder (a fake REST API for testing)
        api_url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make the API request
        response = requests.get(api_url)
        
        # Check if request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:", response.json())
            
            # Generate a random filename with .py extension
            random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
            
            # Save the response data to the randomly named file
            with open(random_filename, 'w') as file:
                file.write(f"# API Response saved from {api_url}\n")
                file.write("# Response data:\n")
                file.write(f"data = {response.json()}\n")
            
            print(f"Response saved to {random_filename}")
            return random_filename
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()