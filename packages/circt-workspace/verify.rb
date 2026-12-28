# frozen_string_literal: true

# Run before bundle install. The workspace's gitlinks are the lockfile.
require 'json'
require 'open3'

module PackagePins
  ROOT = File.expand_path('../..', __dir__)
  MAP = JSON.parse(File.read(File.join(__dir__, 'projects.json'))).fetch('projects')
  module_function

  def git(*args)
    out, err, ok = Open3.capture3('git', *args, chdir: ROOT)
    raise "git #{args.join(' ')} failed: #{err.strip}" unless ok.success?

    out.chomp
  end

  def verify
    projects = MAP.keys.reject { |name| name == 'circt-workspace' }.sort
    pins = {}
    git('ls-tree', '-r', '-z', 'HEAD', '--', 'packages').split("\0").each do |entry|
      mode, _, object, path = entry.split(/\s+/, 4)
      pins[path] = object if mode == '160000'
    end
    expected = projects.map { |name| "packages/#{name}" }
    raise 'The workspace gitlinks and projects.json differ' unless pins.keys.sort == expected

    errors = []
    projects.each do |project|
      path = "packages/#{project}"
      url = git('config', '-f', '.gitmodules', '--get', "submodule.#{path}.url")
      errors << "#{project} has an unexpected URL" unless url == "https://github.com/circtio/#{project}.git"
      # A child without .git would otherwise resolve the parent repository.
      unless File.exist?(File.join(ROOT, path, '.git'))
        errors << "#{project} is not initialized"
        next
      end
      actual = git('-C', path, 'rev-parse', 'HEAD')
      pin = pins.fetch(path)
      errors << "#{project} is at #{actual}, expected #{pin}" unless actual == pin
      puts "#{project.ljust(20)} #{actual}"
    end
    unless errors.empty?
      warn errors.join("\n")
      abort 'Save any local changes, then run git submodule update --init --recursive -- packages'
    end
    puts "Verified #{projects.size} pinned circtio repositories."
  end
end

PackagePins.verify if $PROGRAM_NAME == __FILE__
