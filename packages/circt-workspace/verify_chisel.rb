# frozen_string_literal: true

# This runs offline. The separate conformance job compares surface.tsv
# to the pinned Scala source JAR, including excluded source files.
ENV['RHDL_MINIMAL_RUNTIME'] = '1'
packages = File.expand_path('..', __dir__)
%w[support dsl sim-ruby components test].each do |name|
  $LOAD_PATH.unshift File.join(packages, "circt-rb/gems/circt-#{name}/lib")
end
require 'circt/components'
require 'circt/test'
require_relative '../circt-rb/test/typed_suite'

module ChiselMatrix
  # The grade describes the verification target. A new or untested feature
  # must still pass the inventory, public API and evidence checks below.
  RATINGS = {
    '🟢 Green' => %w[Portable Ruby Compiler],
    '🟡 Yellow' => %w[RTL MLIR BMC],
    '🔴 Red' => []
  }.freeze

  module_function

  def inventory(dir)
    header, *lines = File.readlines(File.join(dir, 'surface.tsv'), chomp: true)
    raise 'Invalid Chisel inventory heading' unless header == "capability\tsource"
    groups, files = [], []
    lines.each do |line|
      key, source, extra = line.split("\t", -1)
      raise "Invalid inventory row #{line}" if extra || !source&.match?(%r{\A(?:chisel3|chiseltest|circt)/[\w/]+\.scala\z})
      files << source
      next if %w[-experimental -internal -scala -deprecated].include?(key)
      raise "Unclassified file #{source}" unless key.match?(/\A[a-z_]+\z/)
      groups << key
    end
    raise 'Chisel source list must be unique and sorted' unless files == files.uniq.sort
    groups.uniq.sort
  end

  def members(cell)
    entries = cell.split(', ')
    entries.map do |entry|
      match = /\A`([^`]+)`\z/.match(entry)
      raise "Expected a code span, got #{entry.inspect}" unless match
      match[1]
    end
  end

  def check_api(api)
    name, separator, method = api.partition(/[.#]/)
    owner = name.split('::').reduce(CIRCT) { |mod, key| mod.const_get(key, false) }
    case separator
    when '#' then return if owner.public_method_defined?(method)
    when '.' then return if owner.respond_to?(method)
    when '' then return if owner.is_a?(Module)
    end
    raise "Missing public Ruby API CIRCT::#{api}"
  end

  def verify(packages)
    TypedSuite.verify!
    source = File.join(packages, 'circt-conformance/chisel')
    guide = File.join(packages, 'circt-docs/docs/public/reference/chisel-compatibility.md')
    required = inventory(source)
    oracle = Dir.glob('traces/*.tsv', base: source).map do |file|
      raise "Empty reference trace #{file}" if File.foreach(File.join(source, file)).take(2).length < 2
      "oracle/#{File.basename(file, '.tsv')}"
    end
    scripts = TypedSuite::PORTABLE + TypedSuite::ADVANCED
    raise 'Missing packet router test' unless File.file?(File.join(packages, 'circt-rb-examples/test/packet_router.rb'))
    expected = (scripts + oracle + ['packet_router']).sort
    rows, evidence, apis = [], [], []
    counts = Hash.new(0)
    page = File.read(guide, encoding: 'UTF-8')
    page.each_line do |line|
      next unless line.start_with?('| `')
      key, marked, description, api, tests, extra = line[1..].strip.delete_suffix('|').split('|').map(&:strip)
      id = members(key).fetch(0)
      unless required.include?(id) && description && !description.empty? && tests && !extra
        raise "Invalid Chisel capability row #{line}"
      end
      color, target = marked.split(' ', 2)
      rating = RATINGS.find { |_, targets| targets.include?(target) }&.first
      raise "Invalid target or rating for #{id}: #{marked}" unless rating&.start_with?("#{color} ")

      counts[rating] += 1
      methods, checks = members(api), members(tests)
      raise "Missing evidence for #{id}" if methods.empty? || checks.empty?
      methods.each { |method| check_api(method) }
      if %w[RTL MLIR BMC].include?(target) && (checks & TypedSuite::ADVANCED).empty?
        raise "#{id} needs a test on its specialized target"
      end
      rows << id
      apis.concat(methods)
      evidence.concat(checks)
    end
    unless rows.sort == required
      duplicates = rows.tally.select { |_, count| count > 1 }.keys
      raise "Chisel capability matrix incomplete. Missing #{required - rows}, duplicates #{duplicates}"
    end
    RATINGS.each_key do |rating|
      next if page.include?("\n| #{rating} | #{counts[rating]} |")

      raise "Expected #{counts[rating]} capability groups for #{rating}"
    end
    unless evidence.uniq.sort == expected
      raise "Check the linked tests. Missing #{expected - evidence}, unknown #{evidence - expected}"
    end
    puts "Verified #{rows.size} Chisel capability groups, #{apis.uniq.size} public Ruby APIs and #{expected.size} test references."
  end
end

ChiselMatrix.verify(packages) if $PROGRAM_NAME == __FILE__
