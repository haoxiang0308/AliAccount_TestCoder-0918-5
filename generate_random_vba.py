import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}.vba"

def copy_macro_to_random_vba():
    """Copy the macro content to a randomly named .vba file"""
    # Read the original macro content
    with open('/workspace/format_excel_macro.bas', 'r') as f:
        macro_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the macro content to the random filename
    with open(random_filepath, 'w') as f:
        f.write(macro_content)
    
    print(f"Macro saved to randomly named file: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    copy_macro_to_random_vba()