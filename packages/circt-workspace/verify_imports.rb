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

  def report(top, fresh_files: nil)
    path, = PROJECTS.fetch(top)
    metadata = JSON.parse(File.read(File.join(ROOT, path, 'import_report.json')))
    source = metadata.fetch('source_import', metadata)
    raise "Unexpected source top in #{path}" unless source.fetch('top') == top
    raise "Missing Moore evidence in #{path}" unless source.fetch('dialect') == 'moore'

    counts = coverage(source.fetch('modules'))
    if fresh_files
      unless fresh_files.positive? && fresh_files == counts[:total]
        raise "Incomplete source tree in #{path}"
      end
      puts "#{top} matches the reference import, including #{fresh_files} Ruby files and provenance."
    else
      puts "#{top} has #{counts[:total]} Ruby classes in the checked-in report."
    end
    puts "  #{counts[:reusable]} reusable, #{counts[:fixed]} fixed specializations, " \
         "#{counts[:unparameterized]} without parameters."
    puts "  #{counts[:width_definitions]} of #{counts[:parameterized_definitions]} parameterized source " \
         "definitions yielded a reusable class."
    reasons = counts[:fixed_reasons].map { |code, n| "#{code} (#{n})" }
    puts "  Fixed classes by limiting construct: #{reasons.join(', ')}." unless reasons.empty?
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

      report(top, fresh_files: built.keys.count { |name| name.end_with?('.rb') })
    end
  end
end

if $PROGRAM_NAME == __FILE__
  report_only = ARGV.first == '--report'
  ARGV.shift if report_only
  projects = ARGV.empty? ? VerifyImports::PROJECTS.keys : ARGV
  unless (projects - VerifyImports::PROJECTS.keys).empty?
    abort "Usage: ruby #{__FILE__} [--report] [#{VerifyImports::PROJECTS.keys.join(' | ')} ...]"
  end
  projects.each { |project| report_only ? VerifyImports.report(project) : VerifyImports.check(project) }
end
