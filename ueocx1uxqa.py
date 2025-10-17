import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # True relationship: y = 2.5 * x + 1.0 + noise
    y = 2.5 * X + 1.0 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Build a simple linear regression model
def build_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), activation='linear')
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Generate training data
X_train, y_train = generate_data(1000)
X_test, y_test = generate_data(200)

# Build the model
model = build_linear_model()

print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=50,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Make predictions
sample_predictions = model.predict(X_test[:5])
print(f"\nSample predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.3f}, Predicted: {sample_predictions[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

# Print learned parameters (should be close to true values: weight=2.5, bias=1.0)
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.3f} (true: 2.5)")
print(f"Bias: {bias[0]:.3f} (true: 1.0)")