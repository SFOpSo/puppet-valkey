# @summary Main class for installing and configuring Valkey
#
# @example Basic usage
#   include valkey
#
# @example With custom configuration
#   class { 'valkey':
#     bind       => ['0.0.0.0'],
#     port       => 6379,
#     maxmemory  => '2gb',
#     appendonly => true,
#   }
#
# @example Cluster configuration
#   class { 'valkey':
#     cluster_enabled      => true,
#     cluster_config_file  => 'nodes.conf',
#     cluster_node_timeout => 5000,
#     appendonly           => true,
#   }
#
# @param manage_package Whether to manage the valkey package
# @param package_name Name of the valkey package to install
# @param package_ensure Package ensure value (installed, latest, absent, or version)
# @param service_name Name of the valkey service
# @param service_ensure Desired service state
# @param service_enable Whether to enable the service at boot
# @param service_manage Whether the service resource should be managed
# @param manage_service_file Whether to manage the systemd service file
# @param config_dir Directory for valkey configuration
# @param config_dir_mode Permissions for config directory
# @param config_file Path to main valkey configuration file
# @param config_file_orig Path to puppet-managed config file
# @param config_file_mode Permissions for config file
# @param config_owner Owner of config files
# @param config_group Group for config files
# @param log_dir Directory for log files
# @param log_dir_mode Permissions for log directory
# @param log_file Path to the log file
# @param workdir Working directory for valkey
# @param workdir_mode Permissions for working directory
# @param pid_file Path to PID file
# @param bin_path Path to valkey binaries
# @param daemonize Whether valkey should daemonize
# @param service_user User to run valkey as
# @param service_group Group to run valkey as
# @param ulimit_managed Whether to manage ulimit settings
# @param bind IP addresses to bind to
# @param port Port to listen on
# @param unixsocket Path to unix socket
# @param unixsocketperm Unix socket permissions
# @param timeout Client timeout in seconds
# @param tcp_keepalive TCP keepalive interval
# @param tcp_backlog TCP backlog size
# @param log_level Log verbosity level
# @param databases Number of databases
# @param maxclients Maximum number of clients
# @param protected_mode Whether protected mode is enabled
# @param save_db_to_disk Whether to save RDB snapshots
# @param save_db_to_disk_interval Hash of save intervals (seconds => changes)
# @param dbfilename Name of RDB file
# @param rdbcompression Whether to compress RDB files
# @param appendonly Whether to enable AOF persistence
# @param appendfilename Name of AOF file
# @param appendfsync AOF fsync policy
# @param auto_aof_rewrite_min_size Minimum AOF size for rewrite
# @param auto_aof_rewrite_percentage AOF growth percentage to trigger rewrite
# @param maxmemory Maximum memory to use
# @param maxmemory_policy Memory eviction policy
# @param maxmemory_samples Number of samples for eviction
# @param replicaof Master server for replication (host port)
# @param masterauth Password for master authentication
# @param replica_serve_stale_data Whether replica serves stale data
# @param replica_read_only Whether replica is read-only
# @param repl_ping_replica_period Replication ping interval
# @param repl_timeout Replication timeout
# @param repl_backlog_size Replication backlog size
# @param repl_backlog_ttl Replication backlog TTL
# @param cluster_enabled Whether cluster mode is enabled
# @param cluster_config_file Cluster configuration file name
# @param cluster_node_timeout Cluster node timeout in ms
# @param slowlog_log_slower_than Slowlog threshold in microseconds
# @param slowlog_max_len Maximum slowlog entries
# @param requirepass Password required for clients
# @param rename_commands Hash of commands to rename
# @param acls Array of ACL rules
# @param tls_port TLS port (enables TLS)
# @param tls_cert_file Path to TLS certificate
# @param tls_key_file Path to TLS private key
# @param tls_ca_cert_file Path to TLS CA certificate
# @param tls_auth_clients TLS client authentication mode
# @param extra_config_file Path to additional config file to include
# @param custom_options Hash of additional config options
#
class valkey (
  # Package management
  Boolean $manage_package                                   = $valkey::params::manage_package,
  String[1] $package_name                                   = $valkey::params::package_name,
  String[1] $package_ensure                                 = $valkey::params::package_ensure,

  # Service management
  String[1] $service_name                                   = $valkey::params::service_name,
  Stdlib::Ensure::Service $service_ensure                   = $valkey::params::service_ensure,
  Boolean $service_enable                                   = $valkey::params::service_enable,
  Boolean $service_manage                                   = $valkey::params::service_manage,
  Boolean $manage_service_file                              = $valkey::params::manage_service_file,

  # Paths and directories
  Stdlib::Absolutepath $config_dir                          = $valkey::params::config_dir,
  Stdlib::Filemode $config_dir_mode                         = $valkey::params::config_dir_mode,
  Stdlib::Absolutepath $config_file                         = $valkey::params::config_file,
  Stdlib::Absolutepath $config_file_orig                    = $valkey::params::config_file_orig,
  Stdlib::Filemode $config_file_mode                        = $valkey::params::config_file_mode,
  String[1] $config_owner                                   = $valkey::params::config_owner,
  String[1] $config_group                                   = $valkey::params::config_group,
  Stdlib::Absolutepath $log_dir                             = $valkey::params::log_dir,
  Stdlib::Filemode $log_dir_mode                            = $valkey::params::log_dir_mode,
  Stdlib::Absolutepath $log_file                            = $valkey::params::log_file,
  Stdlib::Absolutepath $workdir                             = $valkey::params::workdir,
  Stdlib::Filemode $workdir_mode                            = $valkey::params::workdir_mode,
  Stdlib::Absolutepath $pid_file                            = $valkey::params::pid_file,
  Stdlib::Absolutepath $bin_path                            = $valkey::params::bin_path,
  Boolean $daemonize                                        = $valkey::params::daemonize,
  String[1] $service_user                                   = $valkey::params::service_user,
  String[1] $service_group                                  = $valkey::params::service_group,
  Boolean $ulimit_managed                                   = $valkey::params::ulimit_managed,

  # Network configuration
  Array[Stdlib::IP::Address] $bind                          = $valkey::params::bind,
  Stdlib::Port $port                                        = $valkey::params::port,
  Optional[Stdlib::Absolutepath] $unixsocket                = $valkey::params::unixsocket,
  Optional[Stdlib::Filemode] $unixsocketperm                = $valkey::params::unixsocketperm,
  Integer[0] $timeout                                       = $valkey::params::timeout,
  Integer[0] $tcp_keepalive                                 = $valkey::params::tcp_keepalive,
  Integer[0] $tcp_backlog                                   = $valkey::params::tcp_backlog,

  # General configuration
  Enum['debug', 'verbose', 'notice', 'warning'] $log_level   = $valkey::params::log_level,
  Integer[1] $databases                                     = $valkey::params::databases,
  Integer[1] $maxclients                                    = $valkey::params::maxclients,
  Boolean $protected_mode                                   = $valkey::params::protected_mode,

  # RDB persistence
  Boolean $save_db_to_disk                                  = $valkey::params::save_db_to_disk,
  Hash[String, String] $save_db_to_disk_interval            = $valkey::params::save_db_to_disk_interval,
  String[1] $dbfilename                                     = $valkey::params::dbfilename,
  Boolean $rdbcompression                                   = $valkey::params::rdbcompression,

  # AOF persistence
  Boolean $appendonly                                       = $valkey::params::appendonly,
  String[1] $appendfilename                                 = $valkey::params::appendfilename,
  Enum['always', 'everysec', 'no'] $appendfsync             = $valkey::params::appendfsync,
  String[1] $auto_aof_rewrite_min_size                      = $valkey::params::auto_aof_rewrite_min_size,
  Integer[0] $auto_aof_rewrite_percentage                   = $valkey::params::auto_aof_rewrite_percentage,

  # Memory management
  Optional[String[1]] $maxmemory                            = $valkey::params::maxmemory,
  Optional[Enum[
    'volatile-lru', 'allkeys-lru', 'volatile-lfu', 'allkeys-lfu',
    'volatile-random', 'allkeys-random', 'volatile-ttl', 'noeviction'
  ]] $maxmemory_policy                                      = $valkey::params::maxmemory_policy,
  Optional[Integer[1]] $maxmemory_samples                   = $valkey::params::maxmemory_samples,

  # Replication
  Optional[String[1]] $replicaof                            = $valkey::params::replicaof,
  Optional[Variant[String[1], Sensitive[String[1]]]] $masterauth = $valkey::params::masterauth,
  Boolean $replica_serve_stale_data                         = $valkey::params::replica_serve_stale_data,
  Boolean $replica_read_only                                = $valkey::params::replica_read_only,
  Integer[1] $repl_ping_replica_period                      = $valkey::params::repl_ping_replica_period,
  Integer[1] $repl_timeout                                  = $valkey::params::repl_timeout,
  String[1] $repl_backlog_size                              = $valkey::params::repl_backlog_size,
  Integer[0] $repl_backlog_ttl                              = $valkey::params::repl_backlog_ttl,

  # Cluster configuration
  Boolean $cluster_enabled                                  = $valkey::params::cluster_enabled,
  String[1] $cluster_config_file                            = $valkey::params::cluster_config_file,
  Integer[1] $cluster_node_timeout                          = $valkey::params::cluster_node_timeout,

  # Slowlog
  Integer[-1] $slowlog_log_slower_than                      = $valkey::params::slowlog_log_slower_than,
  Integer[0] $slowlog_max_len                               = $valkey::params::slowlog_max_len,

  # Security
  Optional[Variant[String[1], Sensitive[String[1]]]] $requirepass = $valkey::params::requirepass,
  Hash[String, String] $rename_commands                     = $valkey::params::rename_commands,
  Array[String] $acls                                       = $valkey::params::acls,

  # TLS configuration
  Optional[Stdlib::Port] $tls_port                          = $valkey::params::tls_port,
  Optional[Stdlib::Absolutepath] $tls_cert_file             = $valkey::params::tls_cert_file,
  Optional[Stdlib::Absolutepath] $tls_key_file              = $valkey::params::tls_key_file,
  Optional[Stdlib::Absolutepath] $tls_ca_cert_file          = $valkey::params::tls_ca_cert_file,
  Enum['yes', 'no', 'optional'] $tls_auth_clients           = $valkey::params::tls_auth_clients,

  # Additional configuration
  Optional[Stdlib::Absolutepath] $extra_config_file         = undef,
  Hash[String, Variant[String, Integer, Boolean]] $custom_options = {},
) inherits valkey::params {
  contain valkey::install
  contain valkey::config
  contain valkey::service

  Class['valkey::install']
  -> Class['valkey::config']
  ~> Class['valkey::service']
}
