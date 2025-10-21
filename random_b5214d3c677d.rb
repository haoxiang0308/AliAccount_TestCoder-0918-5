#!/usr/bin/env ruby

# Create an array of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a different approach:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing map/select to demonstrate more block usage:"
doubled_numbers = array.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers from the array: #{doubled_numbers}"