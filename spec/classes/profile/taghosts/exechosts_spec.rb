# frozen_string_literal: true

require "spec_helper"

describe "nebula::profile::taghosts::exechosts" do
  on_supported_os(supported_os: Nebula.supported_os).each do |os, os_facts|
    context "on #{os}" do
      let(:facts) { os_facts }

      it { is_expected.to contain_file("/usr/local/bin/taghosts") }
      it { is_expected.to contain_file("/usr/local/bin/exechosts") }
      it {
        is_expected.to contain_file("/usr/local/bin/clean-host")
          .with_content(/^DOMAIN=default.invalid$/)
          .with_content(/^PUPPET=puppet$/)
      }
    end
  end
end
