import json
import random
import string
from typing import Dict, Any


def save_user_data_to_random_file(user_data: Dict[str, Any], file_extension: str = "json") -> str:
    """
    Manipulates a user data dictionary and saves it to a file with a random name.
    
    Args:
        user_data (dict): Dictionary containing user information
        file_extension (str): Extension for the output file (default: "json")
    
    Returns:
        str: The name of the file that was created
    """
    # Manipulate the user data dictionary (example manipulations)
    processed_data = user_data.copy()
    
    # Add a timestamp or ID if not present
    if 'id' not in processed_data:
        processed_data['id'] = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    
    # Add creation timestamp
    import datetime
    processed_data['created_at'] = datetime.datetime.now().isoformat()
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    full_filename = f"{random_filename}.{file_extension}"
    
    # Save the manipulated data to the file
    with open(full_filename, 'w', encoding='utf-8') as file:
        if file_extension.lower() == 'json':
            json.dump(processed_data, file, indent=2, ensure_ascii=False)
        else:
            # For non-JSON files, save as string representation
            file.write(str(processed_data))
    
    return full_filename


def load_user_data_from_file(filename: str) -> Dict[str, Any]:
    """
    Loads user data from a file.
    
    Args:
        filename (str): Name of the file to load data from
    
    Returns:
        dict: The loaded user data
    """
    with open(filename, 'r', encoding='utf-8') as file:
        if filename.endswith('.json'):
            return json.load(file)
        else:
            # For non-JSON files, return as a dictionary with the content as a string
            content = file.read()
            return {'content': content}


# Example usage
if __name__ == "__main__":
    # Sample user data
    user_info = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York"
    }
    
    # Save user data to a file with random name
    filename = save_user_data_to_random_file(user_info)
    print(f"User data saved to: {filename}")
    
    # Load the data back to verify
    loaded_data = load_user_data_from_file(filename)
    print("Loaded data:", loaded_data)