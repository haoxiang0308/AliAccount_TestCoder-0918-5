import random
import string
import os

def calculate_factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def save_factorial_function():
    """
    Generate a random filename and save the factorial function to it.
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}.py"
    
    # Create the content for the file
    content = '''def calculate_factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Example usage:
if __name__ == "__main__":
    print("Factorial of 5:", calculate_factorial(5))
    print("Factorial of 0:", calculate_factorial(0))
    print("Factorial of 10:", calculate_factorial(10))
'''
    
    # Write the content to the randomly named file
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Factorial function saved to {filename}")
    return filename

# Run the function to create the file
if __name__ == "__main__":
    save_factorial_function()