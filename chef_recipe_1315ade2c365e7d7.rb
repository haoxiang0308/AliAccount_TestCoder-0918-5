# A Chef recipe to install a package
# This is a simple example that installs the 'curl' package

package 'curl' do
  action :install
end

# Example with additional configuration
package 'vim' do
  action :install
  # You can specify version if needed
  # version '8.2.2317'
end

# Conditional installation example
package 'git' do
  action :install
  not_if { ::File.exist?('/usr/bin/git') }  # Only install if git doesn't exist
end