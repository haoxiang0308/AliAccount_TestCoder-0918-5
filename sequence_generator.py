import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with timestamp"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"sequence_{timestamp}_{random_string}.txt"

def generate_sequence_with_list_comprehension():
    """Simulate Erlang list comprehension to generate a sequence"""
    # This mimics Erlang's [X * 2 || X <- lists:seq(1, 10)] 
    sequence = [x * 2 for x in range(1, 11)]
    return sequence

def main():
    # Generate the sequence using list comprehension
    sequence = generate_sequence_with_list_comprehension()
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Write the sequence to the file
    with open(filename, 'w') as f:
        f.write(f"Generated sequence: {sequence}\n")
        f.write(f"Sequence generated using list comprehension similar to Erlang's [X * 2 || X <- lists:seq(1, 10)]\n")
    
    print(f"Sequence {sequence} saved to file: {filename}")

if __name__ == "__main__":
    main()