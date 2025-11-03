#!/usr/bin/env ruby

# Array to iterate through
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts 'Using .each block to iterate through array:'
array.each do |element|
  puts element
end

puts
puts 'Using .each block with a different approach:'
array.each { |element| puts "Element: #{element}" }

puts
puts 'Using select and block to filter numbers:'
numbers = array.select { |element| element.is_a?(Numeric) }
puts "Numbers in the array: #{numbers}"

puts
puts 'Using map and block to transform elements:'
doubled_numbers = array.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    element
  end
end
puts "Transformed array: #{doubled_numbers}"
