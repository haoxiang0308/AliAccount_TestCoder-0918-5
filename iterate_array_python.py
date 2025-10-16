#!/usr/bin/env python3

# Create a list of sample elements (similar to Ruby array)
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

print("Iterating through array using a function (similar to Ruby block):")
for element in array:
    print(element)

print("\nUsing enumerate (similar to each_with_index in Ruby):")
for index, element in enumerate(array):
    print(f"{index}: {element}")