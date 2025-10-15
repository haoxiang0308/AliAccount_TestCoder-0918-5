import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model takes an input of size input_size and outputs a single value
    representing the probability of the positive class.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Define dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization for faster training
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    """Generate a random filename for the model file."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

# Example usage:
if __name__ == "__main__":
    # Create a model with 10 input features
    model = BinaryClassifier(input_size=10)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    
    # Create a sample input tensor
    sample_input = torch.randn(1, 10)  # Batch size of 1, 10 features
    
    # Forward pass
    output = model(sample_input)
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output value: {output.item():.4f}")
    
    # Generate a random filename and save the model code to it
    random_filename = create_random_filename()
    print(f"\nModel code would be saved to: {random_filename}")
    
    # Save the model architecture to a file
    torch.save(model.state_dict(), "binary_classifier_weights.pth")
    print("Model weights saved to 'binary_classifier_weights.pth'")