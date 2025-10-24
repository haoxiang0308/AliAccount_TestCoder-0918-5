import random
import string

def process_numbers(numbers):
    """Process a list of numbers to calculate sum, average, max, and min."""
    if not numbers:
        return 0.0, 0.0, 0, 0  # Default values for empty list
    
    sum_val = sum(numbers)
    avg = sum_val / len(numbers)
    max_val = max(numbers)
    min_val = min(numbers)
    
    return sum_val, avg, max_val, min_val

def generate_random_filename(extension):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

# Example list of numbers to process
numbers = [1, 5, 3, 9, 2, 8, 4, 7, 6, 10, -3, 15, 12]

print("Original list of numbers:", numbers)

# Process the numbers
sum_val, avg, max_val, min_val = process_numbers(numbers)

print(f"Sum: {sum_val:.2f}")
print(f"Average: {avg:.2f}")
print(f"Maximum: {max_val}")
print(f"Minimum: {min_val}")

# Format the results
results = f"Numbers: {numbers}\nSum: {sum_val:.2f}\nAverage: {avg:.2f}\nMaximum: {max_val}\nMinimum: {min_val}"

# Generate a random filename
filename = generate_random_filename(".txt")

# Save results to the file
with open(filename, 'w') as file:
    file.write(results)

print(f"\nResults saved to file: {filename}")