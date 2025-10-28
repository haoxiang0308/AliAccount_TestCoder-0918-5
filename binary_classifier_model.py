import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification
        return x

def create_random_filename():
    """Generate a random filename for the model script."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

if __name__ == "__main__":
    # Example usage
    input_size = 10  # Number of input features
    model = BinaryClassifier(input_size)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Test with a random input
    test_input = torch.randn(5, input_size)  # Batch of 5 samples
    output = model(test_input)
    print(f"\nInput shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values: {output.flatten()}")
    
    # Save this script with a random name
    import shutil
    import os
    
    random_filename = create_random_filename()
    output_path = os.path.join("/workspace", random_filename)
    
    # Copy the current script to the new random filename
    script_content = '''import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification
        return x

if __name__ == "__main__":
    # Example usage
    input_size = 10  # Number of input features
    model = BinaryClassifier(input_size)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Test with a random input
    test_input = torch.randn(5, input_size)  # Batch of 5 samples
    output = model(test_input)
    print(f"\\nInput shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values: {output.flatten()}")
'''
    
    with open(output_path, 'w') as f:
        f.write(script_content)
    
    print(f"\\nModel code saved to: {output_path}")