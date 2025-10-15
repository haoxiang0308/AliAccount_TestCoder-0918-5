#!/usr/bin/env ruby

# Create an array of elements
array = [1, 2, 3, 4, 5, "hello", "world", 6.28]

# Use a block to iterate through the array and print each element
puts "Iterating through array using a block:"
array.each do |element|
  puts element
end

# Alternative method using curly braces for the block
puts "\nIterating again with a different block syntax:"
array.each { |element| puts "Element: #{element}" }