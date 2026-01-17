# @summary Installs and configures Valkey Sentinel
#
# @example Basic sentinel configuration
#   class { 'valkey::sentinel':
#     master_name => 'mymaster',
#     redis_host  => '192.168.1.10',
#     redis_port  => 6379,
#     quorum      => 2,
#   }
#
# @param master_name Name of the master to monitor
# @param redis_host IP address of the Valkey master
# @param redis_port Port of the Valkey master
# @param quorum Number of sentinels needed for failover decision
# @param sentinel_port Port for sentinel to listen on
# @param auth_pass Password for master authentication
# @param sentinel_auth_pass Password for sentinel-to-sentinel auth
# @param down_after Milliseconds before master is considered down
# @param failover_timeout Failover timeout in milliseconds
# @param parallel_sync Number of replicas to reconfigure in parallel
# @param config_file Path to sentinel configuration file
# @param config_file_orig Path to puppet-managed config
# @param config_file_mode Permissions for config file
# @param service_name Name of the sentinel service
# @param package_name Name of the sentinel package
# @param manage_package Whether to manage the package
# @param package_ensure Package ensure value
# @param service_ensure Desired service state
# @param service_enable Whether to enable service at boot
# @param log_file Path to sentinel log file
# @param log_level Log verbosity level
# @param pid_file Path to sentinel PID file
# @param working_dir Sentinel working directory
# @param daemonize Whether sentinel should daemonize
# @param bind IP addresses to bind to
# @param protected_mode Whether protected mode is enabled
# @param announce_ip IP to announce to other sentinels
# @param announce_port Port to announce to other sentinels
# @param notification_script Script to call on events
# @param client_reconfig_script Script to call on failover
# @param tls_port TLS port for sentinel
# @param tls_cert_file Path to TLS certificate
# @param tls_key_file Path to TLS private key
# @param tls_ca_cert_file Path to TLS CA certificate
# @param tls_auth_clients TLS client authentication mode
# @param tls_replication Whether to use TLS for replication
# @param acls Array of ACL rules
#
class valkey::sentinel (
  String[1] $master_name                                     = 'mymaster',
  Stdlib::Host $redis_host                                   = '127.0.0.1',
  Stdlib::Port $redis_port                                   = 6379,
  Integer[1] $quorum                                         = 2,
  Stdlib::Port $sentinel_port                                = 26379,
  Optional[Variant[String[1], Sensitive[String[1]]]] $auth_pass = undef,
  Optional[Variant[String[1], Sensitive[String[1]]]] $sentinel_auth_pass = undef,
  Integer[1] $down_after                                     = 30000,
  Integer[1] $failover_timeout                               = 180000,
  Integer[1] $parallel_sync                                  = 1,
  Stdlib::Absolutepath $config_file                          = $valkey::params::sentinel_config_file,
  Stdlib::Absolutepath $config_file_orig                     = $valkey::params::sentinel_config_file_orig,
  Stdlib::Filemode $config_file_mode                         = '0640',
  String[1] $service_name                                    = $valkey::params::sentinel_service_name,
  String[1] $package_name                                    = $valkey::params::sentinel_package_name,
  Boolean $manage_package                                    = true,
  String[1] $package_ensure                                  = 'installed',
  Stdlib::Ensure::Service $service_ensure                    = 'running',
  Boolean $service_enable                                    = true,
  Stdlib::Absolutepath $log_file                             = $valkey::params::sentinel_log_file,
  Enum['debug', 'verbose', 'notice', 'warning'] $log_level   = 'notice',
  Stdlib::Absolutepath $pid_file                             = $valkey::params::sentinel_pid_file,
  Stdlib::Absolutepath $working_dir                          = $valkey::params::sentinel_working_dir,
  Boolean $daemonize                                         = $valkey::params::sentinel_daemonize,
  Array[Stdlib::IP::Address] $bind                           = ['127.0.0.1'],
  Boolean $protected_mode                                    = true,
  Optional[Stdlib::IP::Address] $announce_ip                 = undef,
  Optional[Stdlib::Port] $announce_port                      = undef,
  Optional[Stdlib::Absolutepath] $notification_script        = undef,
  Optional[Stdlib::Absolutepath] $client_reconfig_script     = undef,
  Optional[Stdlib::Port] $tls_port                           = undef,
  Optional[Stdlib::Absolutepath] $tls_cert_file              = undef,
  Optional[Stdlib::Absolutepath] $tls_key_file               = undef,
  Optional[Stdlib::Absolutepath] $tls_ca_cert_file           = undef,
  Enum['yes', 'no', 'optional'] $tls_auth_clients            = 'optional',
  Boolean $tls_replication                                   = false,
  Array[String] $acls                                        = [],
) inherits valkey::params {
  if $manage_package and $package_name != $valkey::params::package_name {
    package { $package_name:
      ensure => $package_ensure,
      before => File[$config_file_orig],
    }
  }

  file { $config_file_orig:
    ensure  => file,
    owner   => 'root',
    group   => $valkey::params::service_group,
    mode    => $config_file_mode,
    content => epp('valkey/sentinel.conf.epp', {
        master_name            => $master_name,
        redis_host             => $redis_host,
        redis_port             => $redis_port,
        quorum                 => $quorum,
        sentinel_port          => $sentinel_port,
        auth_pass              => $auth_pass,
        sentinel_auth_pass     => $sentinel_auth_pass,
        down_after             => $down_after,
        failover_timeout       => $failover_timeout,
        parallel_sync          => $parallel_sync,
        log_file               => $log_file,
        log_level              => $log_level,
        pid_file               => $pid_file,
        working_dir            => $working_dir,
        daemonize              => $daemonize,
        bind                   => $bind,
        protected_mode         => $protected_mode,
        announce_ip            => $announce_ip,
        announce_port          => $announce_port,
        notification_script    => $notification_script,
        client_reconfig_script => $client_reconfig_script,
        tls_port               => $tls_port,
        tls_cert_file          => $tls_cert_file,
        tls_key_file           => $tls_key_file,
        tls_ca_cert_file       => $tls_ca_cert_file,
        tls_auth_clients       => $tls_auth_clients,
        tls_replication        => $tls_replication,
        acls                   => $acls,
    }),
  }

  exec { 'cp-valkey-sentinel-config':
    path    => ['/bin', '/usr/bin'],
    command => "cp -p ${config_file_orig} ${config_file}",
    unless  => "test ${config_file} -nt ${config_file_orig}",
    require => File[$config_file_orig],
    notify  => Service[$service_name],
  }

  service { $service_name:
    ensure => $service_ensure,
    enable => $service_enable,
  }
}
