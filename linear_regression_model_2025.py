import tensorflow as tf
import numpy as np

# Generate some dummy data for training
# Features (X) and labels (y) with a linear relationship y = 2*X + 1 + noise
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 2 * X_train + 1 + 0.01 * np.random.randn(100, 1).astype(np.float32)

# Define the model: A simple linear layer (Dense with no activation)
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model with an optimizer and loss function
model.compile(optimizer='sgd', loss='mean_squared_error')

# Print the model architecture
model.summary()

# Train the model
print("Training the model...")
model.fit(X_train, y_train, epochs=50, verbose=0)

# Print the learned weights (slope and intercept)
weights, bias = model.layers[0].get_weights()
print(f"Learned slope (weight): {weights[0][0]:.4f}")
print(f"Learned intercept (bias): {bias[0]:.4f}")

# Make a prediction on a new value
new_X = np.array([[0.5]], dtype=np.float32)
predicted_y = model.predict(new_X)
print(f"Prediction for X={new_X[0][0]}: y={predicted_y[0][0]:.4f}")