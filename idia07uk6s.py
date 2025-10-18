# Filtered DataFrame saved to this file

import pandas as pd

# Filtered DataFrame
filtered_data = {'Name': ['Bob', 'Charlie', 'Eve', 'Grace', 'Henry'], 'Age': [30, 35, 32, 31, 29], 'City': ['London', 'Paris', 'Sydney', 'Rome', 'Madrid'], 'Salary': [60000, 70000, 65000, 68000, 58000]}

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(df_filtered)
