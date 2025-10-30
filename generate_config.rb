require 'erb'
require 'securerandom'

# Define configuration data
config_data = {
  server_name: 'web-server-01',
  port: 8080,
  environment: 'production',
  database_url: 'postgresql://db.example.com/myapp'
}

# Create binding for ERB template
b = binding
config_data.each { |key, value| b.local_variable_set(key, value) }

# Read the template
template_content = File.read('/workspace/config.erb')

# Process the template
renderer = ERB.new(template_content)
generated_config = renderer.result(b)

# Generate random filename
random_filename = "/workspace/config_#{SecureRandom.hex(8)}.yml"

# Write the generated configuration to the random-named file
File.write(random_filename, generated_config)

puts "Generated configuration file: #{random_filename}"