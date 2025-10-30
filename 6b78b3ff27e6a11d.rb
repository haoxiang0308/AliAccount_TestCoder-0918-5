# Chef recipe to create a user
user 'myuser' do
  comment 'My User'
  uid 1001
  gid 'users'
  home '/home/myuser'
  shell '/bin/bash'
  password '$1$hashedpassword$example'  # This should be a properly hashed password
  action :create
end