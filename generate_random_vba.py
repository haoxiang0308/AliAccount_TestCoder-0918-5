import os
import random
import string
import shutil

# Read the original VBA macro
with open('format_excel_macro.vba', 'r') as f:
    vba_content = f.read()

# Generate a random name for the new VBA file
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'

# Write the content to the new randomly named file
with open(random_name, 'w') as f:
    f.write(vba_content)

print(f"VBA macro saved to: {random_name}")