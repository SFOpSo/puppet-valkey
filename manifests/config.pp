# @summary Configures Valkey
# @api private
class valkey::config {
  assert_private()

  File {
    owner => $valkey::config_owner,
    group => $valkey::config_group,
    mode  => $valkey::config_file_mode,
  }

  file { $valkey::config_dir:
    ensure => directory,
    mode   => $valkey::config_dir_mode,
  }

  file { $valkey::log_dir:
    ensure => directory,
    owner  => $valkey::service_user,
    group  => $valkey::service_group,
    mode   => $valkey::log_dir_mode,
  }

  file { $valkey::workdir:
    ensure => directory,
    owner  => $valkey::service_user,
    group  => $valkey::service_group,
    mode   => $valkey::workdir_mode,
  }

  # Generate the main configuration file
  file { $valkey::config_file_orig:
    ensure  => file,
    content => epp('valkey/valkey.conf.epp'),
  }

  # Copy the puppet-managed config to the active config
  # This allows for local overrides that won't be clobbered
  exec { 'cp-valkey-config':
    path    => ['/bin', '/usr/bin'],
    command => "cp -p ${valkey::config_file_orig} ${valkey::config_file}",
    unless  => "test ${valkey::config_file} -nt ${valkey::config_file_orig}",
    require => File[$valkey::config_file_orig],
  }

  if $valkey::ulimit_managed {
    contain valkey::ulimit
  }
}
