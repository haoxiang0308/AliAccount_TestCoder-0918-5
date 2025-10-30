import tensorflow as tf
import numpy as np
import os

# Generate random data for demonstration
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_slope = 2.5
true_intercept = -1.3
y = true_slope * X + true_intercept + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Create and compile the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss:.4f}, Final MAE: {mae:.4f}")

# Print learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned slope: {weights[0][0]:.4f}, Learned intercept: {bias[0]:.4f}")
print(f"True slope: {true_slope:.4f}, True intercept: {true_intercept:.4f}")

# Save the model
model.save('trained_linear_model.h5')
print("Model saved as 'trained_linear_model.h5'")