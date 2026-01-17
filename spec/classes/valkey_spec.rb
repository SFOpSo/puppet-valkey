# frozen_string_literal: true

require 'spec_helper'

describe 'valkey' do
  on_supported_os.each do |os, os_facts|
    context "on #{os}" do
      let(:facts) { os_facts }

      context 'with default parameters' do
        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_class('valkey') }
        it { is_expected.to contain_class('valkey::install') }
        it { is_expected.to contain_class('valkey::config') }
        it { is_expected.to contain_class('valkey::service') }

        it { is_expected.to contain_package('valkey').with_ensure('installed') }

        case os_facts[:os]['family']
        when 'Debian'
          it { is_expected.to contain_service('valkey-server').with_ensure('running').with_enable(true) }
          it { is_expected.to contain_file('/etc/valkey').with_ensure('directory') }
          it { is_expected.to contain_file('/var/log/valkey').with_ensure('directory') }
          it { is_expected.to contain_file('/var/lib/valkey').with_ensure('directory') }
        when 'RedHat'
          it { is_expected.to contain_service('valkey').with_ensure('running').with_enable(true) }
          it { is_expected.to contain_file('/etc/valkey').with_ensure('directory') }
        end
      end

      context 'with custom port' do
        let(:params) { { port: 6380 } }

        it { is_expected.to compile.with_all_deps }
      end

      context 'with cluster enabled' do
        let(:params) do
          {
            cluster_enabled: true,
            cluster_config_file: 'nodes.conf',
            cluster_node_timeout: 5000,
          }
        end

        it { is_expected.to compile.with_all_deps }
      end

      context 'with appendonly enabled' do
        let(:params) { { appendonly: true } }

        it { is_expected.to compile.with_all_deps }
      end

      context 'with custom bind addresses' do
        let(:params) { { bind: ['0.0.0.0'] } }

        it { is_expected.to compile.with_all_deps }
      end

      context 'with maxmemory set' do
        let(:params) do
          {
            maxmemory: '2gb',
            maxmemory_policy: 'allkeys-lru',
          }
        end

        it { is_expected.to compile.with_all_deps }
      end

      context 'with replication configured' do
        let(:params) do
          {
            replicaof: '192.168.1.10 6379',
            masterauth: sensitive('secretpassword'),
          }
        end

        it { is_expected.to compile.with_all_deps }
      end

      context 'with package management disabled' do
        let(:params) { { manage_package: false } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.not_to contain_package('valkey') }
      end

      context 'with service management disabled' do
        let(:params) { { service_manage: false } }

        it { is_expected.to compile.with_all_deps }
      end
    end
  end
end
