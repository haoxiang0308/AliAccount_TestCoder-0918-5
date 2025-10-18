import tensorflow as tf
import numpy as np

# Generate simple sample data
np.random.seed(42)
X = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y = np.array([[3.0], [5.0], [7.0], [9.0], [11.0]], dtype=np.float32)  # y = 2*x + 1

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Using simpler optimizer
              loss='mean_squared_error',
              metrics=['mae'])

# Display model summary
model.summary()

# Train the model for fewer epochs
history = model.fit(X, y, epochs=10, verbose=1)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.2f}")
print(f"Learned bias: {bias[0]:.2f}")

# Make predictions
predictions = model.predict(X)
print(f"Predictions: {predictions.flatten()}")
print(f"Actual values: {y.flatten()}")

print("Simple linear regression model created and trained successfully!")