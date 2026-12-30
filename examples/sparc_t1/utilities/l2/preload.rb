# frozen_string_literal: true

require_relative '../l2'
require 'shellwords'

module SparcT1
  module L2
    # The same sorted Sun hierarchy is exchanged with either model.
    # Only the C++ binding step knows the FIRRTL backing instance suffix.
    module Preload
      extend self

      ROOT = File.expand_path('../..', __dir__)

      def options(profile:)
        check_profile!(profile)
        [File.join(ROOT, "simulation/l2/#{profile}.vlt"), '-CFLAGS', "-I#{Shellwords.escape(ROOT)}"]
      end

      def write(path, diag, profile:)
        check_profile!(profile)
        initial = L2.warm(diag.memory)
        requested = L2.witnesses(diag.expected_bytes.keys)
        layout = L2.layout
        raise ArgumentError, 'unexpected L2 memory' unless ((initial.keys | requested.keys) - layout.keys).empty?

        File.open(path, 'wx') do |io|
          io.puts "T1-L2-1 #{profile}"
          layout.each do |name, width|
            writes = initial.dig(name, :rows) || {}
            reads = requested.dig(name, :rows) || {}
            io.puts "#{name} #{width} #{writes.size} #{reads.size}"
            writes.sort.each { |row, value| io.printf("%d %0*x\n", row, width / 4, value) }
            reads.keys.sort.each { |row| io.puts row }
          end
        end
        path
      end

      def readback(path, diag)
        addresses = diag.expected_bytes.keys
        table = L2.witnesses(addresses)
        File.open(path) do |io|
          raise ArgumentError, 'missing L2 dump header' unless io.gets == "T1-L2-READBACK-1\n"

          table.sort.each do |name, entry|
            entry[:rows].keys.sort.each do |row|
              line = io.gets
              match = line&.match(/\A#{Regexp.escape(name)} #{row} (\h{#{entry[:width] / 4}})\n\z/)
              raise ArgumentError, "invalid L2 dump at #{name}[#{row}]" unless match

              entry[:rows][row] = match[1].hex
            end
          end
          raise ArgumentError, 'trailing L2 observations' unless io.eof?
        end
        L2.readback(table, addresses)
      end

      private

      def check_profile!(profile)
        return if %i[reference raised].include?(profile)

        raise ArgumentError, "unsupported L2 profile #{profile.inspect}"
      end
    end
  end
end
