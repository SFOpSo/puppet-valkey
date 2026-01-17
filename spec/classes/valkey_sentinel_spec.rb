# frozen_string_literal: true

require 'spec_helper'

describe 'valkey::sentinel' do
  on_supported_os.each do |os, os_facts|
    context "on #{os}" do
      let(:facts) { os_facts }

      context 'with default parameters' do
        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_class('valkey::sentinel') }

        case os_facts[:os]['family']
        when 'Debian'
          it { is_expected.to contain_service('valkey-sentinel').with_ensure('running').with_enable(true) }
        when 'RedHat'
          it { is_expected.to contain_service('valkey-sentinel').with_ensure('running').with_enable(true) }
        end
      end

      context 'with custom master configuration' do
        let(:params) do
          {
            master_name: 'mymaster',
            redis_host: '192.168.1.10',
            redis_port: 6379,
            quorum: 2,
          }
        end

        it { is_expected.to compile.with_all_deps }
      end

      context 'with authentication' do
        let(:params) do
          {
            auth_pass: sensitive('masterpassword'),
            sentinel_auth_pass: sensitive('sentinelpassword'),
          }
        end

        it { is_expected.to compile.with_all_deps }
      end

      context 'with custom failover settings' do
        let(:params) do
          {
            down_after: 60_000,
            failover_timeout: 300_000,
            parallel_sync: 2,
          }
        end

        it { is_expected.to compile.with_all_deps }
      end

      context 'with custom bind addresses' do
        let(:params) { { bind: ['0.0.0.0'] } }

        it { is_expected.to compile.with_all_deps }
      end
    end
  end
end
