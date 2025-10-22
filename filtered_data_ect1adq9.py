# Filtered DataFrame saved to this file

import pandas as pd

data = {
    'Name': ['Bob', 'Charlie', 'Frank', 'Grace'],
    'Age': [np.int64(30), np.int64(35), np.int64(40), np.int64(33)],
    'City': ['London', 'Paris', 'Berlin', 'Madrid'],
    'Salary': [np.int64(60000), np.int64(70000), np.int64(80000), np.int64(65000)],
}

filtered_data = pd.DataFrame(data)
print('Filtered DataFrame:')
print(filtered_data)
