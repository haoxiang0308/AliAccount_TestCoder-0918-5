require "http_client"

# Example Crystal program using external shards
puts "Crystal program using shards example"

# Using the http_client shard
begin
  response = HTTPClient.get("https://httpbin.org/get")
  puts "Status: #{response.status_code}"
  puts "Response: #{response.body}"
rescue ex
  puts "Error making HTTP request: #{ex.message}"
end

# Demonstrate other common shard usage patterns
puts "\nThis program shows how to use external dependencies with Crystal shards."
puts "To run this program, you would typically:"
puts "1. Run 'shards install' to install dependencies"
puts "2. Run 'crystal run src/main.cr' to execute"
puts "3. Or run 'shards build' to compile an executable"