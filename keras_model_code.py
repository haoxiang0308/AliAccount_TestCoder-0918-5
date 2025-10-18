import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"model_{random_string}.py"

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 10 neurons, ReLU activation
])

# Print model summary
model.summary()

# Generate random filename
random_filename = generate_random_filename()
print(f"Saving model code to: {random_filename}")

# Save the model code to the randomly named file
model_code = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),
])

# Print model summary
model.summary()
'''

with open(random_filename, 'w') as f:
    f.write(model_code)

print(f"Model saved to {random_filename}")