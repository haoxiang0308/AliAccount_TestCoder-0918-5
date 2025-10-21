import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 45, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., people with age > 28 and salary > 55000)
filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]

print("\nFiltered DataFrame (Age > 28 and Salary > 55000):")
print(filtered_df)

# Generate a random filename for the .py file
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"filtered_data_{random_string}.py"

random_filename = generate_random_filename()

# Create the content for the new .py file
file_content = f'''# Generated file: {random_filename}

import pandas as pd

# Filtered DataFrame
filtered_data = {filtered_df.to_dict(orient="records")}

# Convert to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from this file:")
print(filtered_df)
'''

# Write the content to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"\nFiltered DataFrame has been saved to '{random_filename}'")
print(f"File exists: {os.path.exists(random_filename)}")