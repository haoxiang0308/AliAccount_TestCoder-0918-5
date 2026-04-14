# Chef recipe for configuring firewall rules
# This recipe uses the iptables resource to manage firewall rules

default_action :create

# Define default firewall rules
firewall_rule 'allow_ssh' do
  port 22
  protocol :tcp
  action :accept
  source '0.0.0.0/0'
  description 'Allow SSH access from anywhere'
end

firewall_rule 'allow_http' do
  port 80
  protocol :tcp
  action :accept
  source '0.0.0.0/0'
  description 'Allow HTTP traffic'
end

firewall_rule 'allow_https' do
  port 443
  protocol :tcp
  action :accept
  source '0.0.0.0/0'
  description 'Allow HTTPS traffic'
end

firewall_rule 'allow_loopback' do
  interface 'lo'
  action :accept
  description 'Allow loopback traffic'
end

# Default deny rule for incoming traffic (applied last)
firewall_rule 'deny_all_incoming' do
  direction :inbound
  action :drop
  position 9999
  description 'Drop all other incoming traffic'
end

# Log dropped packets
firewall_rule 'log_dropped' do
  action :log
  log_level 'info'
  description 'Log dropped packets'
end
