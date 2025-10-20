import random
import string
import os

# Read the original script content
with open('/workspace/image_processor.py', 'r') as f:
    script_content = f.read()

# Generate a random filename with .py extension
random_filename = 'random_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the script with the random filename
random_filepath = f'/workspace/{random_filename}'
with open(random_filepath, 'w') as f:
    f.write(script_content)

print(f"Script saved with random name: {random_filename}")