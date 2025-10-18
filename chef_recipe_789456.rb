# Chef recipe to install a package
#
# This recipe installs the curl package on the system

# Install the curl package
package 'curl' do
  action :install
end

# Optional: Print a message after installation
log 'Curl package has been installed successfully' do
  level :info
end