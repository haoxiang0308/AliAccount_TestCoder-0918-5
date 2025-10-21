# Chef recipe to create a user

# Create a user with default settings
user 'example_user' do
  comment 'Example User Account'
  uid 1234
  gid 'users'
  home '/home/example_user'
  shell '/bin/bash'
  password '$1$somehashedpassword'  # This is a placeholder hash
  action :create
end

# Create the user's home directory
directory '/home/example_user' do
  owner 'example_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end