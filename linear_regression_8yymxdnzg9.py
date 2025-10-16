import numpy as np
import tensorflow as tf
from sklearn.model_selection import train_test_split

# Generate some sample data for linear regression
np.random.seed(42)
X = 2 * np.random.rand(100, 1)  # 100 samples, 1 feature
y = 4 + 3 * X + np.random.randn(100, 1)  # Linear relation with noise

# Split the data into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# Create a simple linear regression model using TensorFlow
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Stochastic Gradient Descent
              loss='mean_squared_error',
              metrics=['mae'])  # Mean Absolute Error

# Train the model
print('Training the model...')
history = model.fit(X_train, y_train, 
                    epochs=50, 
                    verbose=0,  # Set to 1 to see training progress
                    validation_split=0.2)

# Evaluate the model
print('Evaluating the model...')
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f'Test Loss (MSE): {test_loss:.4f}')
print(f'Test MAE: {test_mae:.4f}')

# Make predictions
predictions = model.predict(X_test)

# Print the first few predictions vs actual values
print('
First 5 predictions vs actual values:')
for i in range(5):
    print(f'Predicted: {predictions[i][0]:.2f}, Actual: {y_test[i][0]:.2f}')

# Get model parameters
weights, bias = model.layers[0].get_weights()
print(f'
Learned weight: {weights[0][0]:.2f}')
print(f'Learned bias: {bias[0]:.2f}')
print(f'Expected weight: 3, Expected bias: 4')

# Save the model
model.save('linear_regression_model.h5')
print('
Model saved as linear_regression_model.h5')

print('
TensorFlow linear regression model completed successfully!')
