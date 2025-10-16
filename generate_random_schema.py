import random
import string
import os

def generate_random_filename():
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.graphql"

# Read the original schema
with open('/workspace/schema.graphql', 'r') as f:
    schema_content = f.read()

# Generate a random filename
random_filename = generate_random_filename()
random_filepath = f'/workspace/{random_filename}'

# Write the schema content to the random file
with open(random_filepath, 'w') as f:
    f.write(schema_content)

print(f"Schema saved to: {random_filepath}")