#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate through array:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each_with_index block:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing block with select to filter elements:"
numbers = array.select { |element| element.is_a?(Numeric) }
puts "Numeric elements: #{numbers}"

puts "\nUsing block with map to transform elements:"
doubled_numbers = array.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    element
  end
end
puts "Transformed array: #{doubled_numbers}"