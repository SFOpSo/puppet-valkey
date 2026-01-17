# @summary Manages the Valkey service
# @api private
class valkey::service {
  assert_private()

  if $valkey::service_manage {
    service { $valkey::service_name:
      ensure => $valkey::service_ensure,
      enable => $valkey::service_enable,
    }
  }
}
