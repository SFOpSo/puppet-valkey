# @summary Installs the Valkey package
# @api private
class valkey::install {
  assert_private()

  if $valkey::manage_package {
    package { $valkey::package_name:
      ensure => $valkey::package_ensure,
    }
  }
}
