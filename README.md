# puppet-valkey

Puppet Module to Manage Valkey

## Description

This module installs and configures [Valkey](https://valkey.io/), a high-performance key-value datastore that is fully compatible with Redis OSS 7.2. Valkey is an open-source fork of Redis maintained by the Linux Foundation.

## Usage

### Basic Installation

```puppet
include valkey
```

### Custom Configuration

```puppet
class { 'valkey':
  bind       => ['0.0.0.0'],
  port       => 6379,
  maxmemory  => '2gb',
  appendonly => true,
}
```

### Cluster Configuration

```puppet
class { 'valkey':
  cluster_enabled      => true,
  cluster_config_file  => 'nodes.conf',
  cluster_node_timeout => 5000,
  appendonly           => true,
}
```

### Replication (Replica)

```puppet
class { 'valkey':
  replicaof  => '192.168.1.10 6379',
  masterauth => Sensitive('secretpassword'),
}
```

### Sentinel Configuration

```puppet
class { 'valkey::sentinel':
  master_name => 'mymaster',
  redis_host  => '192.168.1.10',
  redis_port  => 6379,
  quorum      => 2,
  auth_pass   => Sensitive('masterpassword'),
}
```

## Parameters

See the [REFERENCE.md](REFERENCE.md) for a complete list of parameters (generate with `puppet strings generate --format markdown`).

### Key Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `bind` | IP addresses to bind to | `['127.0.0.1']` |
| `port` | Port to listen on | `6379` |
| `maxmemory` | Maximum memory limit | `undef` |
| `maxmemory_policy` | Eviction policy when maxmemory is reached | `undef` |
| `appendonly` | Enable AOF persistence | `false` |
| `cluster_enabled` | Enable cluster mode | `false` |
| `requirepass` | Password for client authentication | `undef` |

## Requirements

- Puppet 7.x or 8.x
- puppetlabs/stdlib >= 9.0.0
- puppet/systemd >= 2.0.0

## Supported Operating Systems

- Debian 11, 12
- Ubuntu 20.04, 22.04, 24.04
- RHEL/CentOS/AlmaLinux/Rocky 8, 9, 10
- Fedora 40, 41
- Arch Linux

## Development

```bash
# Install dependencies
bundle install

# Run tests
bundle exec rake spec

# Run linting
bundle exec rake lint

# Run all checks
bundle exec rake test
```

## Migration from Redis

Valkey is designed as a drop-in replacement for Redis 7.2. When migrating:

1. Valkey uses `valkey-server` and `valkey-cli` binaries (symlinks to Redis names may be available)
2. Configuration files use the same format as Redis
3. RDB and AOF files are compatible

See the [Valkey Migration Guide](https://valkey.io/topics/migration/) for details.

## License

Apache-2.0

## References

- [Valkey Documentation](https://valkey.io/docs/)
- [Vox Pupuli puppet-redis](https://github.com/voxpupuli/puppet-redis) - The Redis module this was based on
