# frozen_string_literal: true

require 'puppetlabs_spec_helper/rake_tasks'
require 'puppet-syntax/tasks/puppet-syntax'
require 'puppet-lint/tasks/puppet-lint'
require 'metadata-json-lint/rake_task'

PuppetLint.configuration.send('disable_80chars')
PuppetLint.configuration.send('disable_140chars')
PuppetLint.configuration.relative = true
PuppetLint.configuration.ignore_paths = ['spec/**/*.pp', 'pkg/**/*.pp', 'vendor/**/*.pp']

desc 'Validate manifests, templates, and ruby files'
task :validate do
  Dir['manifests/**/*.pp'].each do |manifest|
    sh "puppet parser validate --noop #{manifest}"
  end
  Dir['templates/**/*.epp'].each do |template|
    sh "puppet epp validate #{template}"
  end
end

desc 'Run metadata-json-lint'
task :metadata_lint do
  sh 'metadata-json-lint metadata.json'
end

desc 'Run all lint tasks'
task lint: [:lint_puppet, :metadata_lint]

desc 'Run puppet-lint'
task :lint_puppet do
  PuppetLint::RakeTask.new
end

desc 'Run all tests'
task test: [:validate, :lint, :spec]

task default: :test
