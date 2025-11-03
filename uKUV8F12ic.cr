# This is a Crystal program that demonstrates how to use the Shard package manager
# Shards is the package manager for Crystal

require "http/client"

# Example of how to define dependencies in shard.yml (commented as it's not executable code)
# Below is a sample shard.yml content:
=begin
name: my_app
version: 0.1.0

dependencies:
  # Some example dependencies you might add
  # http_client: 
  #   github: your_name/http_client
  #   version: "~> 1.0"
  
targets:
  my_app:
    main: src/my_app.cr
=end

puts "This Crystal program demonstrates how Shards (Crystal's package manager) works."
puts "To use Shards, you would typically:"
puts "1. Create a shard.yml file in your project root"
puts "2. Add dependencies to shard.yml"
puts "3. Run 'shards install' to install dependencies"
puts "4. Use 'require' statements in your code to use the dependencies"

# Example of using a standard library module
response = HTTP::Client.get("https://httpbin.org/get")
puts "Status: #{response.status_code}"
puts "Response headers: #{response.headers}"

# Clean up
response.close