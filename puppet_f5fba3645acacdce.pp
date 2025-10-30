# Puppet manifest to install Apache web server
class apache_install {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    require => Package['apache2'],
  }

  # Make sure the default site is enabled
  exec { 'enable_apache_default_site':
    command     => $facts['os']['family'] ? {
      'Debian' => '/usr/sbin/a2ensite 000-default',
      default  => '/bin/true',  # No action needed on RedHat systems
    },
    subscribe   => Package['apache2'],
    refreshonly => true,
    onlyif      => $facts['os']['family'] ? {
      'Debian' => '/bin/test -f /etc/apache2/sites-available/000-default.conf',
      default  => false,
    },
  }
}

# Include the class
include apache_install