# frozen_string_literal: true

require 'digest'
require 'open3'
require 'pathname'

module SparcT1
  # Resolve Sun's *simulation* file lists. The similarly named FPGA and
  # synthesis manifests omit or substitute parts of the chip.
  class Source
    TOP = 'OpenSPARCT1'
    ROOT = File.expand_path('../reference/OpenSPARCT1.1.7', __dir__)
    REVISION = 'cd7329b3334928e865d70918eabaf988c33e7fd6'
    CHIP = 'tools/src/sims/chip8.config'
    FLAGS = 'verif/env/cmp/chip8_config.v'
    IOP = 'design/sys/iop/rtl/iop.v'
    REQUIRED = {
      'sparc' => (0..7).map { |i| "sparc#{i}" },
      'dram' => %w[dram02 dram13],
      **%w[scbuf scdata sctag].to_h { |name| [name, (0..3).map { |i| "#{name}#{i}" }] },
      'pad_jbusl' => %w[pad_jbusl pad_dbg],
      **%w[fpu ccx ctu efc jbi iobdg pad_misc pad_efc pad_jbusr pad_ddr0 pad_ddr1 pad_ddr2 pad_ddr3].to_h { |name| [name, [name]] }
    }.freeze

    attr_reader :root, :files, :headers, :includes, :defines, :lists, :libraries

    def initialize(root: ROOT)
      @root = File.expand_path(root)
      raise ArgumentError, 'initialize the examples/sparc_t1/reference submodule first' unless File.file?(abs(CHIP))

      chip = read(CHIP)
      @lists = chip.scan(%r{^\s*-flist=\$DV_ROOT/(design/\S+)}).flatten
      flags = chip.scan(/^\s*-config_rtl=(\w+)/).flatten
      raise 'chip8 configuration and RTL header disagree' unless flags.sort == read(FLAGS).scan(/^`define\s+(\w+)/).flatten.sort

      @defines = (flags + chip.scan(/^\s*-sim_build_args=\+define\+(\w+)/).flatten).to_h { |name| [name, '1'] }
      @files, @libraries, @includes, @headers = [], [], [], []
      lists.each { |list| parse_list(list) }
      @files = (files + libraries).uniq
      # The JBI demultiplexer function is included inside its owning module.
      find_includes
      @files -= headers
      check_instances!(read(IOP))
    end

    def top = TOP
    def inputs = [CHIP, FLAGS, *lists, *files, *headers].uniq
    def abs(path) = File.join(root, path)
    def read(path) = File.binread(abs(path)).gsub("\r\n", "\n")

    def verify! = self.class.verify_files!(root, inputs)

    def self.verify_files!(root, inputs)
      revision, status = Open3.capture2('git', '-C', root, 'rev-parse', 'HEAD')
      raise "Expected OpenSPARC T1 1.7 revision #{REVISION}" unless status.success? && revision.strip == REVISION

      table, status = Open3.capture2('git', '-C', root, 'ls-tree', '-r', 'HEAD', '--', '.')
      raise 'Cannot inspect the pinned chip8 source tree' unless status.success?

      blobs = table.scan(/^100\d+ blob (\h+)\t(.+)$/).to_h.invert
      inputs.each do |path|
        data = File.binread(File.join(root, path))
        actual = Digest::SHA1.hexdigest("blob #{data.bytesize}\0#{data}")
        raise "Modified OpenSPARC input #{path}" unless actual == blobs.fetch(path)
      end
      true
    end

    def check_instances!(text)
      body = text.gsub(%r{/\*.*?\*/|//[^\n]*}m, ' ')
      REQUIRED.each do |type, names|
        found = body.scan(/\b#{type}\s+(\w+)\s*\(/).flatten
        raise "Expected #{names.join(', ')} in #{top}, found #{found.join(', ')}" unless found.sort == names.sort
      end
      true
    end

    private

    def relative(base, name)
      path = Pathname.new(base).join(name).cleanpath.to_s
      raise "Unexpected file-list path #{name}" unless path.start_with?('design/sys/iop/', 'lib/')

      path
    end

    def parse_list(list)
      base = File.dirname(list)
      read(list).each_line do |line|
        entry = line.sub(%r{//.*}, '').strip
        case entry
        when '' then next
        when /\A\+define\+(\w+)\z/ then defines[$1] = '1'
        when /\A\+incdir\+(\S+)\z/ then includes << relative(base, $1)
        when /\A-v\s+(\S+\.(?:v|behV))\z/ then libraries << relative(base, $1)
        when /\A[.\/\w-]+\.v\z/ then files << relative(base, entry)
        else raise "Unknown #{list} directive #{entry.inspect}"
        end
      end
      includes.uniq!
    end

    def find_includes
      queue = files.dup
      until queue.empty?
        path = queue.shift
        read(path).scan(/^[ \t]*`include\s+"([^"]+)"/).flatten.each do |name|
          candidates = [File.dirname(path), *includes].uniq.map { |dir| relative(dir, name) }
          header = candidates.find { |choice| File.file?(abs(choice)) }
          raise "Missing #{name} from #{path}" unless header
          next if headers.include?(header)

          headers << header
          queue << header
        end
      end
    end
  end
end
