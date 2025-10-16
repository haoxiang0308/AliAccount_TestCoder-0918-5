import tensorflow as tf
import numpy as np
import os

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow.
    The model has one input and one output, representing y = wx + b
    """
    # Create a Sequential model with one Dense layer
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=[1])
    ])
    
    # Compile the model with optimizer, loss function, and metrics
    model.compile(optimizer='sgd',  # stochastic gradient descent
                  loss='mean_squared_error',
                  metrics=['mae'])  # mean absolute error
    
    return model

def generate_sample_data(num_samples=100):
    """
    Generate sample data for training the linear regression model.
    y = 2x + 1 + noise
    """
    x_train = np.random.uniform(-1, 1, size=(num_samples, 1)).astype(np.float32)
    y_train = 2 * x_train + 1 + np.random.normal(0, 0.1, size=(num_samples, 1)).astype(np.float32)
    
    return x_train, y_train

def main():
    print("Creating a simple linear regression model with TensorFlow...")
    
    # Create the model
    model = create_linear_regression_model()
    
    # Print model summary
    print("\nModel Summary:")
    model.summary()
    
    # Generate sample data
    x_train, y_train = generate_sample_data(1000)
    
    print(f"\nTraining data shape: x_train={x_train.shape}, y_train={y_train.shape}")
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(x_train, y_train, 
                        epochs=100, 
                        verbose=0,  # Set to 1 to see training progress
                        validation_split=0.2)
    
    print("Training completed!")
    
    # Test the model with sample input
    test_input = np.array([[0.5]], dtype=np.float32)
    prediction = model.predict(test_input)
    print(f"\nTest: Input={test_input[0][0]}, Predicted Output={prediction[0][0]:.4f}")
    print(f"Expected Output (approx): {2*test_input[0][0] + 1:.4f}")
    
    # Save the trained model
    model_filename = 'linear_regression_model.h5'
    model.save(model_filename)
    print(f"\nModel saved as {model_filename}")
    
    # Also save in SavedModel format (recommended for production)
    saved_model_dir = 'linear_regression_saved_model'
    model.save(saved_model_dir)
    print(f"Model also saved in SavedModel format as {saved_model_dir}")

if __name__ == "__main__":
    main()