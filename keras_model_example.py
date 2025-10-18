import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(10,)),  # One dense layer with 64 units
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

# Train the model briefly (optional)
# model.fit(x_train, y_train, epochs=1, verbose=0)

# Save the model (optional)
# model.save('my_model.h5')

print("Keras model with one dense layer created successfully!")