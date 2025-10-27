import random
import os

def process_numbers(numbers):
    """Process a list of numbers and return formatted results."""
    sum_val = sum(numbers)
    average = sum_val / len(numbers)
    max_val = max(numbers)
    min_val = min(numbers)
    squared = [x * x for x in numbers]
    
    result = f"""Original numbers: {numbers}
Sum: {sum_val}
Average: {average:.2f}
Max: {max_val}
Min: {min_val}
Squared values: {squared}"""
    
    return result

# Generate a random filename
random_filename = f"output_{random.randint(1000, 9999)}.txt"

# Sample list of numbers to process
numbers = [1, 5, 3, 9, 2, 8, 4, 7, 6]

# Process the numbers
result = process_numbers(numbers)

# Write the result to the file
with open(random_filename, 'w') as f:
    f.write(result)

print(f"Processing complete. Results saved to {random_filename}")
print(result)