import toml
import datetime
import random
import string

# Create a dictionary with datetime value
data = {
    "config_time": datetime.datetime.now().isoformat()
}

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".toml"

# Write the data to the TOML file
with open(random_filename, 'w') as f:
    toml.dump(data, f)

print(f"Created TOML file: {random_filename}")
print(f"Content: {data}")