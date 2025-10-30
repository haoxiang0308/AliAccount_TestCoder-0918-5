import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

def create_model():
    """Create a simple Keras model with one dense layer."""
    # Create a simple model with one dense layer
    model = keras.Sequential()
    model.add(layers.Input(shape=(5,)))  # Add input layer
    model.add(layers.Dense(10, activation='relu'))  # Add dense layer
    
    # Compile the model
    model.compile(optimizer='adam',
                  loss='sparse_categorical_crossentropy',
                  metrics=['accuracy'])
    
    return model

# Define the model structure (weights will be initialized on first use)
model = create_model()

print("Keras model with one dense layer created successfully!")
print("Model definition completed.")
print("Model will initialize weights on first use.")