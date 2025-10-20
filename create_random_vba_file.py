import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}.vba"

def read_macro_content():
    """Read the content of the original VBA macro"""
    with open('/workspace/format_excel_macro.vba', 'r') as file:
        return file.read()

def create_randomly_named_vba_file():
    """Create a new VBA file with random name containing the macro"""
    macro_content = read_macro_content()
    random_filename = generate_random_vba_filename()
    random_file_path = os.path.join('/workspace', random_filename)
    
    with open(random_file_path, 'w') as file:
        file.write(macro_content)
    
    print(f"Created randomly named VBA file: {random_filename}")
    return random_file_path

if __name__ == "__main__":
    file_path = create_randomly_named_vba_file()
    print(f"VBA macro saved to: {file_path}")