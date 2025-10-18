import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame - let's filter for people with salary > 55000
filtered_df = df[df['Salary'] > 55000]

print("\nFiltered DataFrame (Salary > 55000):")
print(filtered_df)

# Generate a random filename for the .py file
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content to save in the Python file
file_content = f'''# This file contains the filtered DataFrame
import pandas as pd

# Filtered data
filtered_data = {filtered_df.to_dict(orient='records')}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from file:")
print(filtered_df)
'''

# Write the content to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"\nFiltered DataFrame saved to: {random_filename}")