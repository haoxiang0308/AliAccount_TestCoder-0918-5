#!/usr/bin/env ruby

# Create an array of elements
fruits = ["apple", "banana", "orange", "grape", "kiwi"]

# Use a block to iterate through the array and print each element
puts "Iterating through array using a block (do...end syntax):"
fruits.each do |fruit|
  puts fruit
end

# Another example with numbers
numbers = [10, 20, 30, 40, 50]

puts "\nIterating through numbers array:"
numbers.each do |num|
  puts "Number: #{num}"
end

# Using curly braces syntax for the block
puts "\nIterating with curly brace syntax:"
fruits.each { |fruit| puts "Fruit: #{fruit}" }

# Using block with index
puts "\nIterating with index:"
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end