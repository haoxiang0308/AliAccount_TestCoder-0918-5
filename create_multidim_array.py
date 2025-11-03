import numpy as np
import random
import string

# Create a multidimensional array (3D array of size 3x4x2)
array = np.zeros((3, 4, 2))

# Fill the array with some values
for i in range(3):
    for j in range(4):
        for k in range(2):
            array[i, j, k] = i * 100 + j * 10 + k

print("Original array:")
print(array)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase, k=10))
filename = f"/workspace/{random_name}.npy"

# Save the array to the file
np.save(filename, array)

print(f"Array saved to: {filename}")

# Also save in text format
txt_filename = f"/workspace/{random_name}.txt"
np.savetxt(txt_filename, array.reshape(-1, array.shape[-1]), fmt='%d', header='3D array reshaped to 2D')

print(f"Array also saved as text to: {txt_filename}")