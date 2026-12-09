# Standalone Puppet manifest (executed via `puppet apply` inside Ansible, no Puppet Master required)

package { ['git', 'docker', 'curl']:
  ensure => installed,
}

service { 'docker':
  ensure  => running,
  enable  => true,
  require => Package['docker'],
}

file { '/opt/rfq-auction-system':
  ensure => directory,
  owner  => 'ec2-user',
  group  => 'ec2-user',
  mode   => '0755',
}

exec { 'add-ec2-user-to-docker-group':
  command => '/usr/sbin/usermod -aG docker ec2-user',
  unless  => '/bin/id -nG ec2-user | /bin/grep -qw docker',
  require => Package['docker'],
}
