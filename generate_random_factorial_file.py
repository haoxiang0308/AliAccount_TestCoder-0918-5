import random
import string
import os

def generate_random_filename(extension=".py", length=10):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return f"{random_string}{extension}"

def factorial(n):
    """
    Calculate the factorial of a number.
    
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

# Generate a random filename
random_filename = generate_random_filename()

# Create the content for the file
file_content = f'''def factorial(n):
    """
    Calculate the factorial of a number.
    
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
    print(f"Factorial of 5 is: {{factorial(5)}}")
    print(f"Factorial of 0 is: {{factorial(0)}}")
    print(f"Factorial of 10 is: {{factorial(10)}}")
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"Factorial function saved to: {random_filename}")