class apache_install {
  package { 'httpd':
    ensure => installed,
  }

  service { 'httpd':
    ensure  => running,
    enable  => true,
    require => Package['httpd'],
  }

  file { '/var/www/html/index.html':
    ensure  => file,
    content => "<html><body><h1>Apache is running!</h1></body></html>",
    require => Service['httpd'],
  }
}

include apache_install