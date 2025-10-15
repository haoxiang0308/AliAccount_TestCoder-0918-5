import json
import random
import string

# Define a User class that mimics the Rust struct
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Create a user instance
user = User("John Doe", 30)

# Generate a random filename
random_filename = f"user_data_{''.join(random.choices(string.digits, k=8))}.json"

# Convert user object to dictionary and serialize to JSON
user_dict = {"name": user.name, "age": user.age}
json_data = json.dumps(user_dict, indent=2)

# Write the JSON data to the file
with open(random_filename, 'w') as file:
    file.write(json_data)

print(f"Created user: {{name: '{user.name}', age: {user.age}}}")
print(f"Saved user data to file: {random_filename}")