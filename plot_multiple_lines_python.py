import numpy as np
import matplotlib.pyplot as plt
import random
import string

# Define the x-axis values
x = np.linspace(0, 2*np.pi, 1000)

# Calculate multiple function values
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.sin(x)*np.cos(x)
y4 = np.sin(2*x)

# Create the plot
plt.figure(figsize=(10, 6))
plt.plot(x, y1, 'r-', linewidth=2, label='sin(x)')
plt.plot(x, y2, 'b--', linewidth=2, label='cos(x)')
plt.plot(x, y3, 'g-.', linewidth=2, label='sin(x)*cos(x)')
plt.plot(x, y4, 'm:', linewidth=2, label='sin(2x)')

plt.title('Multiple Lines Plot')
plt.xlabel('x (radians)')
plt.ylabel('Function values')
plt.legend()
plt.grid(True)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_uppercase + string.digits, k=10)) + '.png'

# Save the figure with the random name
plt.savefig(random_name)
plt.show()

print(f'Plot saved as {random_name}')