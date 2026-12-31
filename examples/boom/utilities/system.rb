# frozen_string_literal: true

require 'json'
require 'fileutils'

module Boom
  module System
    TOP = 'BoomTile'
    COUNT = 218
    REQUIRED = %w[BoomCore BoomFrontend Rob LSU BranchMaskGenerationLogic RenameFreeList RenameBusyTable].freeze
    module_function

    # Select the tile's transitive closure from Chipyard's generated
    # hierarchy. The upstream .f contains absolute paths on the author's PC.
    def sources(root)
      chip = JSON.parse(File.read(File.join(root, 'top_module_hierarchy.json')), max_nesting: false)
      nodes = [chip]
      nodes.each { |node| nodes.concat(node.fetch('instances', [])) }
      tiles = nodes.select { |node| node.fetch('module_name') == TOP }
      raise 'Expected a single BOOM tile' unless tiles.length == 1

      tiles.each { |node| tiles.concat(node.fetch('instances', [])) }
      names = tiles.map { |node| node.fetch('module_name') }.uniq.sort
      models, modules = names.partition { |name| name.end_with?('_ext') }
      raise 'Unexpected BOOM memory inventory' unless models.size == 17 && names.size == COUNT

      paths = modules.map { |name| "rtl/#{name}.#{name == 'plusarg_reader' ? 'v' : 'sv'}" }
      raise 'Invalid BOOM hierarchy' unless paths.all? { |path| File.file?(File.join(root, path)) }

      paths
    end

    def stage(root)
      paths = sources(root)
      assertions = disabled_reads = 0
      paths.each do |name|
        path = File.join(root, name)
        text = File.read(path)
        # No assertion has a side effect. Preserve each surrounding if.
        text.gsub!(/^\s*assert__assert_\d+: assert\([^;\n]+\);/) do
          assertions += 1
          '      begin end'
        end
        # Disabled asynchronous reads have no defined data. Match the
        # two-state initialization policy used by the Verilator harness.
        text.gsub!(/(assign R\d+_data = R\d+_en \? Memory\[R\d+_addr\] : \d+'b)x;/) do
          disabled_reads += 1
          "#{Regexp.last_match(1)}0;"
        end
        File.write(path, text)
      end
      raise 'BOOM simulation adapters no longer match the snapshot' unless assertions == 3 && disabled_reads == 15

      FileUtils.cp(File.join(ROOT, 'simulation/memories.sv'), root)
      File.open(File.join(root, 'root.sv'), 'w') do |file|
        file.puts '`timescale 1ns/1ps'
        (paths + ['memories.sv']).each { |path| file.puts %(`include "#{path}") }
      end
      { include_dirs: [root, File.join(root, 'rtl')], defines: { 'SYNTHESIS' => 1 } }
    end

    def build_args(rtl, _dir)
      ['-DSYNTHESIS', '-DCIRCT_RAISED_TILE', rtl, File.join(ROOT, 'simulation/board.sv')]
    end
  end
end
