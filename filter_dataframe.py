import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame (for example, people older than 28)
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write('# Filtered DataFrame saved to a randomly named .py file\n')
    file.write('import pandas as pd\n\n')
    file.write('# Data for the filtered DataFrame\n')
    file.write('filtered_data = ' + filtered_df.to_json(orient='records', indent=2) + '\n\n')
    file.write('# Convert back to DataFrame\n')
    file.write('filtered_df = pd.DataFrame(filtered_data)\n\n')
    file.write('print("Filtered DataFrame:")\n')
    file.write('print(filtered_df)\n')

print(f"\nFiltered DataFrame saved to {random_filename}")