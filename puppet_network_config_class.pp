# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-network'],
  }
  
  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }
  
  # Set DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp', {
      'dns_servers' => $dns_servers,
    }),
    require => Package['network-manager'],
  }
  
  # Restart network service after changes
  exec { 'restart-network':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }
  
  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    mode    => '0644',
  }
  
  # Network service management
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces.d/${interface}'],
      File['/etc/hostname'],
    ],
    subscribe => [
      File['/etc/network/interfaces.d/${interface}'],
      File['/etc/hostname'],
    ],
  }
}

# Define a network interface resource type
define puppet_network_config::interface(
  String $ipaddress,
  String $netmask = '255.255.255.0',
  Optional[String] $gateway = undef,
  Boolean $use_dhcp = false,
) {
  if $use_dhcp {
    # DHCP configuration
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => "auto ${name}\niface ${name} inet dhcp\n",
    }
  } else {
    # Static IP configuration
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => "auto ${name}\niface ${name} inet static\n  address ${ipaddress}\n  netmask ${netmask}\n" +
                 $gateway ? {
                   undef   => "",
                   default => "  gateway ${gateway}\n",
                 },
    }
  }
}