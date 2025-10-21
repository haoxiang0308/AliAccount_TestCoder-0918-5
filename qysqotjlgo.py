import tensorflow as tf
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
