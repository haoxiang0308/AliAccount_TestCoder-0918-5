require 'erb'
require 'securerandom'

# Define configuration data
@server_name = 'web-server-01'
@port = 8080
@environment = 'production'
@database_url = 'postgresql://db.example.com/myapp'

# Read the template
template_content = File.read('/workspace/config.erb')

# Process the template using instance variables
renderer = ERB.new(template_content)
generated_config = renderer.result(binding)

# Generate random filename
random_filename = "/workspace/config_#{SecureRandom.hex(8)}.yml"

# Write the generated configuration to the random-named file
File.write(random_filename, generated_config)

puts "Generated configuration file: #{random_filename}"