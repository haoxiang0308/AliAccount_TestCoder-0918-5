#!/usr/bin/env ruby

# Create a hash with contact information
contact_info = {
  name: "Juan Pérez",
  email: "juan.perez@example.com",
  phone: "+1-555-123-4567",
  address: {
    street: "123 Main Street",
    city: "New York",
    state: "NY",
    zip_code: "10001"
  },
  social_media: {
    twitter: "@juanperez",
    linkedin: "linkedin.com/in/juanperez"
  },
  notes: "Cliente importante"
}

# Generate a random filename
require 'securerandom'
random_filename = "contact_#{SecureRandom.hex(8)}.rb"

# Save the hash to the file
File.open(random_filename, 'w') do |file|
  file.write("CONTACT_INFO = ")
  file.write(contact_info.to_s)
  file.write("\n")
end

puts "Hash de información de contacto guardado en: #{random_filename}"
puts "Contenido del hash:"
puts contact_info