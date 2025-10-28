import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}.vba"

def copy_macro_to_random_file():
    """Copy the macro content to a randomly named .vba file"""
    # Read the original macro content
    with open('/workspace/format_excel_macro.bas', 'r') as source_file:
        macro_content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the content to the new file
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(macro_content)
    
    print(f"Macro saved to randomly named file: {random_filename}")
    return random_filepath

if __name__ == "__main__":
    filepath = copy_macro_to_random_file()
    print(f"VBA macro successfully saved to: {filepath}")