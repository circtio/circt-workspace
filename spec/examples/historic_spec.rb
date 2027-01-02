# frozen_string_literal: true

require 'json'
require 'digest'
require 'open3'
require 'tmpdir'

RSpec.describe 'Historical systems' do
  root = File.expand_path('../..', __dir__)
  ids = %w[atari2600 apollo cray1 pdp1 amiga i4004 ym2151 pdp11 psx hp35 altair8800 snes]

  it 'lists the twelve distinct boards and supports the examples CLI' do
    list = JSON.parse(File.read(File.join(root, 'examples/common/retro/systems.json')))
    expect(list.keys).to eq(ids)
    help, status = Open3.capture2e(RbConfig.ruby, 'exe/rhdl', 'examples', '--help', chdir: root)
    expect(status).to be_success, help
    expect(help).to include(*ids)
    modules = File.read(File.join(root, '.gitmodules'))
    list.each do |id, config|
      expect(config.fetch('revision')).to match(/\A[0-9a-f]{40}\z/)
      expect(config.fetch('repository')).to match(%r{\Ahttps://github.com/})
      expect(modules).to include("path = examples/#{id}/reference\n\turl = #{config.fetch('repository')}\n")
    end
  end

  it 'keeps the rebuild inputs and the browser catalog in sync' do
    out, status = Open3.capture2e('python3', 'examples/common/retro/bindings.py', '--check', chdir: root)
    expect(status).to be_success, out
  end

  it 'keeps a local cartridge separate from output files, including aliases' do
    Dir.mktmpdir do |dir|
      cartridge = File.join(dir, 'local.bin')
      output = File.join(dir, 'frame.raw')
      File.binwrite(cartridge, "\x00" * 4096)
      File.link(cartridge, output)
      runner = File.join(root, 'examples/atari2600/bin/atari2600')
      out, status = Open3.capture2e(runner, 'demo', '--cycles', '1', '--rom', cartridge, '--panel', output)
      expect(status).not_to be_success
      expect(out).to include('different files')
      expect(File.size(cartridge)).to eq(4096)
    end
  end

  it 'rejects conflicting build modes before starting any external tools' do
    runner = File.join(root, 'examples/atari2600/bin/atari2600')
    Dir.mktmpdir do |dir|
      out, status = Open3.capture2e(runner, 'build', '--out', dir, '--rom-only', '--wasm')
      expect(status).not_to be_success
      expect(out).to include('--rom-only')
      expect(Dir.empty?(dir)).to be(true)
    end
  end

  ids.each do |id|
    it "dispatches the #{id} runner" do
      output, status = Open3.capture2e(RbConfig.ruby, 'exe/rhdl', 'examples', id, '--help', chdir: root)
      expect(status).to be_success, output
      expect(output).to include(id, 'demo', 'build', 'check')
    end

    it "ships checked guest results, hardware and sources for #{id}" do
      out = File.join(root, 'packages/circt-web/assets/processors', id)
      info = JSON.parse(File.read(File.join(out, 'provenance.json')))
      expect(info.fetch('id')).to eq(id)
      expect(info.fetch('checks')).not_to be_empty
      graph = JSON.parse(File.read(File.join(out, 'hierarchy.json')))
      expect(graph.fetch('module_name')).to eq(info.fetch('top'))
      expect(graph.fetch('nets').map { |pin| pin.fetch('name') }).to include(*info.fetch('watch'))
      if id == 'i4004'
        cpu = graph.fetch('instances').find { |instance| instance.fetch('name') == 'cpu' }
        expect(cpu.fetch('connections').map { |port| port.fetch('port_name') }).to include('clk', 'rst')
        expect(cpu.fetch('ports').find { |pin| pin.fetch('name') == 'dbus_in' }.fetch('width')).to eq(4)
      end
      %w[ports.json hierarchy.json source.tar.gz NOTICE].each do |path|
        expect(File.size(File.join(out, path))).to be_positive
      end
      if info.fetch('has_rom')
        expect(Digest::SHA256.file(File.join(out, 'demo.bin')).hexdigest).to eq(info.fetch('rom'))
      end
      if info['video']
        png = File.join(out, 'preview.png')
        expect(File.binread(png, 8, 16).unpack('N2')).to eq(info.fetch('video'))
        expect(Digest::SHA256.file(png).hexdigest).to eq(info.fetch('preview'))
      end
      wasm = File.join(root, 'packages/circt-web/assets/pkg', "#{id}_verilator.wasm")
      expect(Digest::SHA256.file(wasm).hexdigest).to eq(info.fetch('assets').fetch('sha256'))
      expect(File.read(File.join(root, 'examples', id, 'README.md'))).to include(info.fetch('revision')[0, 8])
    end
  end
end
