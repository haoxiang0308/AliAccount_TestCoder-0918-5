import random
import string

def factorial(n):
    """
    Calculate the factorial of a non-negative integer n.
    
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

# Generate a random filename
def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Save the factorial function to a randomly named file
def save_factorial_to_random_file():
    """Save the factorial function to a randomly named file"""
    random_filename = generate_random_filename()
    full_path = f"/workspace/{random_filename}"
    
    with open(full_path, 'w') as f:
        f.write('''def factorial(n):
    """
    Calculate the factorial of a non-negative integer n.
    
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
    return result''')
    
    print(f"Factorial function saved to {full_path}")
    return full_path

# Run the function to save to a random file
if __name__ == "__main__":
    filepath = save_factorial_to_random_file()
    print(f"File created: {filepath}")