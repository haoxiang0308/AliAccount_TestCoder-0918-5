# This is a Crystal program demonstrating how to use Shards (Crystal's package manager)
# 
# To use this program with shards:
# 1. Create a shard.yml file with your dependencies
# 2. Run 'shards install' to install dependencies
# 3. Run 'crystal run crystal_example_1761805713.cr' to execute this file
#
# Example shard.yml content:
# name: my_app
# version: 0.1.0
# 
# dependencies:
#   some_cool_shard:
#     github: user/repo
#     version: ~> 1.0
#
# targets:
#   my_app:
#     main: crystal_example_1761805713.cr

puts "Hello from Crystal with Shards!"
puts "This program demonstrates how to work with Crystal's package manager."

# This would be used if we had actual dependencies:
# require "some_cool_shard"

# Example of how you might use a shard once it's installed:
# SomeCoolShard.do_something() if defined?(SomeCoolShard)

puts "To install shards, you would run: shards install"
puts "To run this program: crystal run crystal_example_1761805713.cr"