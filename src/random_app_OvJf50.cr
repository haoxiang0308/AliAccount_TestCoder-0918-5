require "json"

# This is a Crystal program demonstrating usage of external dependencies
# It uses the JSON module which is part of Crystal's standard library
# but serves as an example of how external dependencies can be used

class Person
  include JSON::Serializable

  property name : String
  property age : Int32
  property email : String

  def initialize(@name, @age, @email)
  end
end

# Create a sample person
person = Person.new("Alice Johnson", 30, "alice@example.com")

# Convert to JSON
json_string = person.to_json
puts "Person as JSON: #{json_string}"

# Parse JSON back to object
parsed_person = Person.from_json(json_string)
puts "Parsed person name: #{parsed_person.name}"
puts "Parsed person age: #{parsed_person.age}"
puts "Parsed person email: #{parsed_person.email}"

# Demonstrate using other standard library modules
puts "\nDemonstrating Crystal's standard library usage:"
puts "Current time: #{Time.local}"
puts "Random number: #{Random.rand(1..100)}"

# Example of using the HTTP client (part of standard library)
puts "\nThis program shows how Crystal uses dependencies."
puts "The JSON module is included via 'require \"json\"' at the top."
puts "When you run 'shards install', Crystal manages all dependencies."