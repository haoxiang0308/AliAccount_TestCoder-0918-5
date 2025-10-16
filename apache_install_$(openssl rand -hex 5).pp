# Puppet manifest to install Apache
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Basic configuration file for Apache (optional)
  file { '/etc/apache2/sites-available/000-default.conf':
    ensure  => file,
    content => "<VirtualHost *:80>\n  DocumentRoot /var/www/html\n  <Directory /var/www/html>\n    Options Indexes FollowSymLinks\n    AllowOverride None\n    Require all granted\n  </Directory>\n</VirtualHost>\n",
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

# Include the class
include apache_install