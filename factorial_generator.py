import random
import string

def calculate_factorial(n):
    """
    Calculate the factorial of a number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def generate_random_filename():
    """Generate a random Python filename."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}.py"

def save_factorial_function():
    """Save the factorial function to a randomly named Python file."""
    # Generate the content for the file
    content = '''def calculate_factorial(n):
    """
    Calculate the factorial of a number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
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
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Write the content to the randomly named file
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Factorial function saved to {filename}")
    return filename

if __name__ == "__main__":
    save_factorial_function()