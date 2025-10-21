#!/usr/bin/env ruby

# Define an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through array and print elements:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = array.map { |element| element.capitalize }
puts "Capitalized elements:"
capitalized.each { |element| puts element }

puts "\nUsing select block to filter elements:"
long_names = array.select { |element| element.length > 5 }
puts "Elements with length > 5:"
long_names.each { |element| puts element }