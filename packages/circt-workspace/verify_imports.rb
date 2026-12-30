# frozen_string_literal: true

require 'digest'
require 'json'
require 'rbconfig'
require 'tmpdir'

# Compare a fresh import to every tracked source, including its provenance.
# Deliberately run the public CLI in a child process without loading the
# candidate classes into the process that compares the files.
module VerifyImports
  ROOT = File.expand_path('../..', __dir__)
  PROJECTS = {
    'ao486' => ['examples/ao486/raised', %w[ao486 import]],
    's1_top' => ['examples/sparc64/raised/s1_top', %w[sparc64 import --top s1_top]],
    'W1' => ['examples/sparc64/raised', %w[sparc64 import --top W1]],
    'OpenSPARCT1' => ['examples/sparc_t1/raised', %w[sparc-t1 import]]
  }.freeze
  module_function

  def inventory(dir)
    Dir.glob('**/*', base: dir, flags: File::FNM_DOTMATCH).sort.each_with_object({}) do |name, files|
      path = File.join(dir, name)
      raise "Unexpected link in #{dir}/#{name}" if File.symlink?(path)

      files[name] = Digest::SHA256.file(path).hexdigest if File.file?(path)
    end
  end

  def coverage(modules)
    counts = { total: modules.size, reusable: 0, fixed: 0, unparameterized: 0 }
    parameterized = []
    reusable = []
    reasons = []
    modules.each do |name, info|
      config = info.fetch('configuration')
      raise "Unknown configuration for #{name}" unless %w[reusable fixed].include?(config)

      group = info.fetch('parameters').empty? ? :unparameterized : config.to_sym
      reason = info['fixed_reason']
      definition = info.fetch('definition')
      parameterized << definition unless group == :unparameterized
      reusable << definition if group == :reusable
      if group == :fixed
        unless reason.is_a?(Hash) && %w[code source].all? { |key| !reason[key].to_s.empty? } &&
               %w[line column].all? { |key| reason[key].is_a?(Integer) && reason[key].positive? }
          raise "Missing or incomplete fixed_reason for #{name}"
        end
        reasons << reason.fetch('code')
      elsif reason
        raise "Unexpected fixed_reason for #{name}"
      end
      counts[group] += 1
    end
    counts.merge(width_definitions: reusable.uniq.size, parameterized_definitions: parameterized.uniq.size,
                 fixed_reasons: reasons.tally.sort.to_h)
  end

  def check(top)
    path, command = PROJECTS.fetch(top)
    checked = File.join(ROOT, path)
    Dir.mktmpdir("verify-#{top}") do |dir|
      system(RbConfig.ruby, 'exe/rhdl', 'examples', *command, '--out', dir, chdir: ROOT, exception: true)
      built = inventory(dir)
      current = inventory(checked)
      # W1 contains the complete s1_top subtree. Its independent reports
      # are verified by the s1_top invocation. Compare every Ruby file twice.
      if top == 'W1'
        current.delete('s1_top/import_report.json')
        current.delete('s1_top/source_manifest.json')
      end
      changed = (built.keys | current.keys).select { |name| built[name] != current[name] }
      raise "#{top} differs in #{changed.size} files\n#{changed.take(20).join("\n")}" unless changed.empty?

      report = JSON.parse(File.read(File.join(dir, 'import_report.json')))
      source = report.fetch('source_import', report)
      raise "Unexpected source top in #{path}" unless source.fetch('top') == top
      raise "Missing Moore evidence in #{path}" unless source.fetch('dialect') == 'moore'

      count = built.keys.count { |name| name.end_with?('.rb') }
      raise "Incomplete source tree in #{path}" unless count.positive? && count == source.fetch('modules').size

      counts = coverage(source.fetch('modules'))
      puts "#{top} matches the reference import, including #{count} Ruby files and provenance."
      puts "  #{counts[:reusable]} reusable, #{counts[:fixed]} fixed specializations, " \
           "#{counts[:unparameterized]} without parameters."
      puts "  #{counts[:width_definitions]} of #{counts[:parameterized_definitions]} parameterized source " \
           "definitions yielded a reusable class."
      reasons = counts[:fixed_reasons].map { |code, n| "#{code} (#{n})" }
      puts "  Fixed classes by limiting construct: #{reasons.join(', ')}." unless reasons.empty?
    end
  end
end

if $PROGRAM_NAME == __FILE__
  projects = ARGV.empty? ? VerifyImports::PROJECTS.keys : ARGV
  projects.each { |project| VerifyImports.check(project) }
end
