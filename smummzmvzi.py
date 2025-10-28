#!/usr/bin/env python3
"""
Python script demonstrating array iteration with a function (similar to Ruby blocks).
This script iterates through an array and prints each element.
"""

def print_element(element):
    """Function to print an element - similar to a Ruby block."""
    print(element)

# Define an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

# Iterate through the array using a loop and apply the function to each element
print("Iterating through array and printing elements:")
for item in array:
    print_element(item)

print("\nUsing list comprehension to demonstrate functional approach:")
[print_element(item) for item in array]