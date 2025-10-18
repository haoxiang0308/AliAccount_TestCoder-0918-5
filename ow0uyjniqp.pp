# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = $facts['networking']['ip'],
  $netmask = $facts['networking']['netmask'],
  $gateway = $facts['networking']['default_gateway'],
  $dns_servers = $facts['networking']['dns']['nameservers']

  # Example: Configure a network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/interface.erb'),
    notify  => Exec['restart_network'],
  }

  # Restart network service after changes
  exec { 'restart_network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Manage DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('puppet_network_config/resolv.conf.epp'),
  }

  # Manage hostname
  file { '/etc/hostname':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "${facts['networking']['hostname']}\n",
  }

  # Example: Configure static IP for interface
  augeas { "static_ip_${interface}":
    context => "/files/etc/network/interfaces",
    changes => [
      "set auto/${interface} ${interface}",
      "set iface/${interface}/family inet",
      "set iface/${interface}/method static",
      "set iface/${interface}/address ${ip_address}",
      "set iface/${interface}/netmask ${netmask}",
      "set iface/${interface}/gateway ${gateway}",
    ],
    onlyif  => "match auto/* contains ${interface}",
  }
}

# Define resource to configure additional network interfaces
define puppet_network_config::interface(
  $ip_address,
  $netmask,
  $gateway = undef,
  $dns_servers = [],
) {
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('puppet_network_config/custom_interface.epp'),
    notify  => Exec['restart_network'],
  }
}