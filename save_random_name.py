import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """Read the original script and save it to a randomly named file"""
    # Read the original script
    with open('/workspace/rest_api_script.py', 'r') as original_file:
        script_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save to the new randomly named file
    with open(f'/workspace/{random_filename}', 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: /workspace/{random_filename}")
    return random_filename

if __name__ == "__main__":
    save_script_to_random_file()