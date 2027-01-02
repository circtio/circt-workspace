# frozen_string_literal: true

namespace :packages do
  def check_packages(*args)
    require_relative '../circt-rb/test/consumer'
    # Resolve dependencies in the checkout's bundle (including vendor/bundle).
    # Only the selected dependencies reach the consumer's separate gem home.
    paths = Gem.path | %w[fiddle syntax_tree].map { |name| Gem::Specification.find_by_name(name).base_dir }
    env = PackageConsumer::CLEAN_ENV.merge('GEM_PATH' => paths.join(File::PATH_SEPARATOR))
    sh env, RbConfig.ruby, File.join(__dir__, 'check.rb'), *args
  end

  desc 'Verify the project graph, Git checkouts and documentation links offline'
  task :verify do
    ruby File.join(__dir__, 'verify.rb')
    ruby File.join(__dir__, 'verify_chisel.rb')
    ruby File.expand_path('../circt-docs/test/links.rb', __dir__), File.expand_path('../..', __dir__)
  end

  desc 'Build and load each SDK and example gem outside the source tree'
  task :check do
    check_packages
  end

  desc 'Also build the installed interpreters and replay conformance vectors'
  task :native do
    check_packages('--native')
  end

  desc 'Check four counter frontends and legacy Ruby conditionals across six simulation engines'
  task :matrix do
    check_packages('--matrix')
  end

  desc 'Validate the serialized artifacts from a live CIRCT compile'
  task :contracts do
    ruby File.expand_path('../circt-contracts/test/artifacts.rb', __dir__)
  end

  def check_without_interpreter(script, *args)
    # Exclude both the interpreter gem and the workspace lib symlinks.
    # Retain Bundler's resolved paths for compiler dependencies like Fiddle.
    paths = $LOAD_PATH.reject { |path| File.file?(File.join(path, 'circt/sim/ruby.rb')) }
    env = { 'RUBYOPT' => nil, 'RUBYLIB' => paths.join(File::PATH_SEPARATOR) }
    sh env, RbConfig.ruby, '--disable-gems', File.join(__dir__, script), *args, verbose: false
  end

  desc 'Compile each SDK and example hardware generator without the Ruby interpreter'
  task :compile_components do
    check_without_interpreter('verify_components.rb')
  end

  desc 'Replay typed Ruby board requests through the native FIRRTL writer (BOARDS=gameboy,ao486,sparc64)'
  task :replay_boards do
    boards = ENV.fetch('BOARDS', '').split(',').map(&:strip)
    check_without_interpreter('replay_boards.rb', *boards)
  end
end

namespace :packages do
  desc 'Compare independent ChiselSim traces and typed Ruby on every portable engine'
  task :chisel do
    engines = ENV.fetch('BACKENDS', 'ruby,interpreter,jit,compiler,arcilator,verilator')
    require_relative '../circt-rb/test/typed_suite'
    TypedSuite.verify!
    env = { 'BACKENDS' => engines }
    sh env, RbConfig.ruby, File.join(__dir__, 'chisel.rb')
    TypedSuite::PORTABLE.each do |name|
      sh env, RbConfig.ruby, File.expand_path("../circt-rb/test/typed/#{name}.rb", __dir__)
    end
    sh env, RbConfig.ruby, File.expand_path('../circt-rb-examples/test/packet_router.rb', __dir__)
    engines.split(',').each do |engine|
      ruby File.expand_path('../circt-docs/examples/typed.rb', __dir__), engine
    end
  end

  desc 'Exercise export-only IP, properties, probes and formal contracts'
  task :chisel_advanced do
    require_relative '../circt-rb/test/typed_suite'
    TypedSuite.verify!
    TypedSuite::ADVANCED.each do |name|
      ruby File.expand_path("../circt-rb/test/typed/#{name}.rb", __dir__)
    end
  end
end
