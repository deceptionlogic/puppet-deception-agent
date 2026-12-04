class deceptionagent::config {
  file{'/etc/deceptionlogic/':
    ensure =>  directory,
    mode   =>  '0755',
}

file { '/etc/deceptionlogic/agent.conf':
  content => template('deceptionagent/agent.conf.erb'),
  owner   => 'root',
  group   => 'root',
  mode    => '0600',
}
}