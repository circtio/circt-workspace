# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'

RSpec.describe 'OpenSPARC T1 private tools setup' do
  let(:command) { File.expand_path('../../../../examples/sparc_t1/bin/setup-diagnostics', __dir__) }

  it 'rejects a modified offline archive before extraction or publishing any files' do
    Dir.mktmpdir do |dir|
      name = 'binutils-sparc64-linux-gnu_2.44-3_amd64.deb'
      File.write(File.join(dir, name), 'damaged')
      prefix = File.join(dir, 'tools')
      output, status = Open3.capture2e({ 'CIRCT_T1_ARCHIVES' => dir }, command, prefix)
      expect(status).not_to be_success
      expect(output).to include('checksum')
      expect(Dir.children(dir)).to eq([name])
    end
  end

  it 'leaves existing prefixes and symlinks alone' do
    Dir.mktmpdir do |dir|
      link = File.join(dir, 'link')
      File.symlink('missing', link)
      [link, dir].each do |prefix|
        output, status = Open3.capture2e({ 'CIRCT_T1_ARCHIVES' => dir }, command, prefix)
        expect(status).not_to be_success
        expect(output).to include('new tools directory')
      end
      expect(File.readlink(link)).to eq('missing')
      expect(Dir.children(dir)).to eq(['link'])
    end
  end
end
