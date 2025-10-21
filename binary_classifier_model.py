import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)

    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))  # Apply ReLU activation after first layer
        x = self.bn1(x)  # Apply batch normalization
        x = F.relu(self.fc2(x))  # Apply ReLU activation after second layer
        x = self.bn2(x)  # Apply batch normalization
        x = self.dropout(x)  # Apply dropout
        x = torch.sigmoid(self.fc3(x))  # Output with sigmoid activation for binary classification
        return x

# Function to create a randomly named file
def create_random_filename():
    """Generate a random filename with a .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Example usage:
if __name__ == "__main__":
    # Define input size (number of features)
    input_size = 10  # Change this to match your data's feature count
    
    # Create an instance of the model
    model = BinaryClassifier(input_size=input_size)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    
    # Example of how to use the model with dummy data
    dummy_input = torch.randn(32, input_size)  # Batch of 32 samples with 'input_size' features
    output = model(dummy_input)
    print(f"\nInput shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output (first 5 values): {output[:5].flatten()}")
    
    # Save the model's state dict (common practice)
    torch.save(model.state_dict(), 'binary_classifier_state_dict.pth')
    print("\nModel state dictionary saved as 'binary_classifier_state_dict.pth'")
    
    # Create and save the model code to a randomly named file
    random_filename = create_random_filename()
    print(f"\nModel code will be saved to: {random_filename}")