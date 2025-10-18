import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(10,))  # Input shape of 10, 64 neurons, ReLU activation
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Example of how to use the model
# Generate dummy data for demonstration
x_train = np.random.random((1000, 10))
y_train = np.random.randint(0, 2, (1000,))

# Train the model for a few epochs (just for demonstration)
# model.fit(x_train, y_train, epochs=5, batch_size=32)

print("Model created successfully!")