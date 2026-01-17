# @summary This class provides default parameters for Valkey.
# @api private
class valkey::params {
  $manage_package        = true
  $package_ensure        = 'installed'
  $service_enable        = true
  $service_ensure        = 'running'
  $service_manage        = true
  $manage_service_file   = false
  $ulimit_managed        = false

  # Common defaults
  $bind                  = ['127.0.0.1']
  $port                  = 6379
  $databases             = 16
  $timeout               = 0
  $tcp_keepalive         = 300
  $tcp_backlog           = 511
  $log_level              = 'notice'
  $maxclients            = 10000
  $protected_mode        = true

  # Persistence defaults
  $appendonly            = false
  $appendfilename        = 'appendonly.aof'
  $appendfsync           = 'everysec'
  $auto_aof_rewrite_min_size = '64mb'
  $auto_aof_rewrite_percentage = 100
  $dbfilename            = 'dump.rdb'
  $rdbcompression        = true
  $save_db_to_disk       = true
  $save_db_to_disk_interval = {
    '900'  => '1',
    '300'  => '10',
    '60'   => '10000',
  }

  # Memory defaults
  $maxmemory             = undef
  $maxmemory_policy      = undef
  $maxmemory_samples     = undef

  # Replication defaults
  $replicaof             = undef
  $masterauth            = undef
  $replica_serve_stale_data = true
  $replica_read_only     = true
  $repl_ping_replica_period = 10
  $repl_timeout          = 60
  $repl_backlog_size     = '1mb'
  $repl_backlog_ttl      = 3600

  # Cluster defaults
  $cluster_enabled       = false
  $cluster_config_file   = 'nodes.conf'
  $cluster_node_timeout  = 15000

  # Slowlog defaults
  $slowlog_log_slower_than = 10000
  $slowlog_max_len       = 128

  # Security
  $requirepass           = undef
  $rename_commands       = {}
  $acls                  = []

  # TLS
  $tls_port              = undef
  $tls_cert_file         = undef
  $tls_key_file          = undef
  $tls_ca_cert_file      = undef
  $tls_auth_clients      = 'optional'

  case $facts['os']['family'] {
    'Debian': {
      $config_dir                = '/etc/valkey'
      $config_dir_mode           = '0755'
      $config_file               = '/etc/valkey/valkey.conf'
      $config_file_orig          = '/etc/valkey/valkey.conf.puppet'
      $config_file_mode          = '0640'
      $config_owner              = 'root'
      $config_group              = 'valkey'
      $log_dir                   = '/var/log/valkey'
      $log_dir_mode              = '0755'
      $log_file                  = '/var/log/valkey/valkey-server.log'
      $package_name              = 'valkey'
      $pid_file                  = '/var/run/valkey/valkey-server.pid'
      $workdir                   = '/var/lib/valkey'
      $workdir_mode              = '0750'
      $bin_path                  = '/usr/bin'
      $unixsocket                = '/var/run/valkey/valkey.sock'
      $unixsocketperm            = '0770'
      $daemonize                 = true
      $service_name              = 'valkey-server'
      $service_group             = 'valkey'
      $service_user              = 'valkey'
      $sentinel_config_file      = '/etc/valkey/sentinel.conf'
      $sentinel_config_file_orig = '/etc/valkey/sentinel.conf.puppet'
      $sentinel_service_name     = 'valkey-sentinel'
      $sentinel_daemonize        = true
      $sentinel_package_name     = 'valkey-sentinel'
      $sentinel_log_file         = '/var/log/valkey/valkey-sentinel.log'
      $sentinel_working_dir      = '/var/lib/valkey'
      $sentinel_pid_file         = '/var/run/valkey/valkey-sentinel.pid'
    }
    'RedHat': {
      $config_dir                = '/etc/valkey'
      $config_dir_mode           = '0755'
      $config_file               = '/etc/valkey/valkey.conf'
      $config_file_orig          = '/etc/valkey/valkey.conf.puppet'
      $config_file_mode          = '0640'
      $config_owner              = 'root'
      $config_group              = 'valkey'
      $log_dir                   = '/var/log/valkey'
      $log_dir_mode              = '0755'
      $log_file                  = '/var/log/valkey/valkey-server.log'
      $package_name              = 'valkey'
      $pid_file                  = '/var/run/valkey/valkey-server.pid'
      $workdir                   = '/var/lib/valkey'
      $workdir_mode              = '0750'
      $bin_path                  = '/usr/bin'
      $unixsocket                = '/var/run/valkey/valkey.sock'
      $unixsocketperm            = '0770'
      $daemonize                 = true
      $service_name              = 'valkey'
      $service_group             = 'valkey'
      $service_user              = 'valkey'
      $sentinel_config_file      = '/etc/valkey/sentinel.conf'
      $sentinel_config_file_orig = '/etc/valkey/sentinel.conf.puppet'
      $sentinel_service_name     = 'valkey-sentinel'
      $sentinel_daemonize        = true
      $sentinel_package_name     = 'valkey'
      $sentinel_log_file         = '/var/log/valkey/valkey-sentinel.log'
      $sentinel_working_dir      = '/var/lib/valkey'
      $sentinel_pid_file         = '/var/run/valkey/valkey-sentinel.pid'
    }
    'Archlinux': {
      $config_dir                = '/etc/valkey'
      $config_dir_mode           = '0755'
      $config_file               = '/etc/valkey/valkey.conf'
      $config_file_orig          = '/etc/valkey/valkey.conf.puppet'
      $config_file_mode          = '0640'
      $config_owner              = 'root'
      $config_group              = 'valkey'
      $log_dir                   = '/var/log/valkey'
      $log_dir_mode              = '0755'
      $log_file                  = '/var/log/valkey/valkey.log'
      $package_name              = 'valkey'
      $pid_file                  = '/run/valkey/valkey.pid'
      $workdir                   = '/var/lib/valkey'
      $workdir_mode              = '0750'
      $bin_path                  = '/usr/bin'
      $unixsocket                = '/run/valkey/valkey.sock'
      $unixsocketperm            = '0770'
      $daemonize                 = false
      $service_name              = 'valkey'
      $service_group             = 'valkey'
      $service_user              = 'valkey'
      $sentinel_config_file      = '/etc/valkey/sentinel.conf'
      $sentinel_config_file_orig = '/etc/valkey/sentinel.conf.puppet'
      $sentinel_service_name     = 'valkey-sentinel'
      $sentinel_daemonize        = false
      $sentinel_package_name     = 'valkey'
      $sentinel_log_file         = '/var/log/valkey/valkey-sentinel.log'
      $sentinel_working_dir      = '/var/lib/valkey'
      $sentinel_pid_file         = '/run/valkey/valkey-sentinel.pid'
    }
    default: {
      fail("Operating system ${facts['os']['name']} is not supported.")
    }
  }
}
