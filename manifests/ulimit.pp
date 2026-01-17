# @summary Manages ulimit settings for Valkey
# @api private
#
# @param nofile Maximum number of open files
#
class valkey::ulimit (
  Integer $nofile = 65536,
) {
  assert_private()

  systemd::manage_dropin { 'valkey-ulimit.conf':
    unit           => "${valkey::service_name}.service",
    service_entry  => {
      'LimitNOFILE' => $nofile,
    },
    notify_service => true,
  }
}
