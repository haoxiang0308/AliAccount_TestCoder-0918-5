import numpy as np

def matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication with NumPy")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.random.randint(1, 10, size=(3, 3))
    matrix_b = np.random.randint(1, 10, size=(3, 3))
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A{matrix_a.shape} × B{matrix_b.shape} = {result.shape}")
    
    return result

if __name__ == "__main__":
    result = matrix_multiplication()
