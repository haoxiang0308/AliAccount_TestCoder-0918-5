# Filtered DataFrame saved to this file

import pandas as pd

data = {
    'Name': ['Bob', 'Charlie', 'Frank', 'Grace'],
    'Age': [30, 35, 40, 33],
    'City': ['London', 'Paris', 'Berlin', 'Madrid'],
    'Salary': [60000, 70000, 80000, 65000],
}

filtered_data = pd.DataFrame(data)
print('Filtered DataFrame:')
print(filtered_data)
