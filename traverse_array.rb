#!/usr/bin/env ruby

# 定义一个数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组："
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组（带索引）："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end

puts "\n使用map块转换数组元素："
squared = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "数字元素的平方: #{squared}"

puts "\n使用select块过滤数组："
numbers = array.select { |item| item.is_a?(Numeric) }
puts "数字元素: #{numbers}"