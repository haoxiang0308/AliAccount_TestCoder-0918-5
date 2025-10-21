import tensorflow as tf
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename for the script"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

# Create the TensorFlow linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error'
)

# Generate a random filename
random_filename = generate_random_filename()
print(f"Generated random filename: {random_filename}")

# Save this script with the random filename
script_content = '''import tensorflow as tf
import numpy as np

# Simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

model.compile(
    optimizer='adam',
    loss='mean_squared_error'
)

print("Simple linear regression model created successfully!")
print("Model summary:")
model.summary()
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_filename}")
print("Model created successfully!")