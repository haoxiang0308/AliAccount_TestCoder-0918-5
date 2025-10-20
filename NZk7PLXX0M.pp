# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface_name = 'eth0'
  $ip_address = '192.168.1.10'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # Define a defined type for adding static routes if needed
  define static_route($destination, $gateway) {
    file { "/etc/network/routes/${name}":
      ensure  => file,
      content => "${destination} via ${gateway}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
}

# Example usage of the class with parameters
class { 'puppet_network_config':
  interface_name => 'eth0',
  ip_address     => '192.168.1.10',
  netmask        => '255.255.255.0',
  gateway        => '192.168.1.1',
}