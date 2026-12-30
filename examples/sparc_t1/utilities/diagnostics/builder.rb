# frozen_string_literal: true

module SparcT1
  module Diagnostics
    class Builder
      ADAPTERS = File.expand_path('../../tools/diagnostics', __dir__)
      MIDAS = 'tools/perlmod/Midas/3.30'
      LIB = "#{MIDAS}/lib/site_perl/5.8.0"

      def initialize(name, tools)
        @name = name
        @profile = Diagnostics.profile(name)
        @tools = tools && File.expand_path('bin', tools)
        @source = "verif/diag/assembly/#{@profile[:source]}"
      end

      def build(output)
        Output.check(output)
        verify_inputs!
        Dir.mktmpdir('t1-midas-') do |scratch|
          # Midas invokes shell command strings. Limit its paths to safe
          # internal aliases, including when the checkout contains spaces.
          raise ArgumentError, 'set TMPDIR to a simple path' unless scratch.match?(%r{\A[\w./-]+\z})

          root = File.join(scratch, 'sun')
          File.symlink(Source::ROOT, root)
          FileUtils.cp(File.join(root, @source), File.join(scratch, 'diag.s'))
          run_midas!(root, scratch)
          license = 'GPLv2_License_OpenSPARCT1.txt'
          FileUtils.cp(File.join(root, license), File.join(scratch, license))
          diagnostic = Artifact.new(@name, scratch)
          publish(scratch, output, diagnostic.metadata)
          diagnostic
        end
      end

      private

      def verify_inputs!
        inputs = [@source, Source::CHIP, 'verif/diag/chip8.diaglist', "verif/diag/#{@profile[:registry]}",
                  'tools/env/tools.tver', 'tools/perlmod/TRELoad.pm', 'GPLv2_License_OpenSPARCT1.txt']
        [MIDAS, 'tools/perlmod/BitFieldTie', 'tools/perlmod/Tie', 'verif/diag/assembly/include'].each do |path|
          Dir.glob("#{path}/**/*", base: Source::ROOT).each do |file|
            inputs << file if File.file?(File.join(Source::ROOT, file))
          end
        end
        Source.verify_files!(Source::ROOT, inputs)
      end

      def run_midas!(root, scratch)
        base = File.join(root, 'tools/perlmod')
        env = {
          'DV_ROOT' => root, 'PERL_MODULE_BASE' => base, 'TRE_ENTRY' => '/',
          'PERL5LIB' => [base, File.join(root, LIB), ENV['PERL5LIB']].compact.join(':'),
          'PATH' => [ADAPTERS, @tools, ENV.fetch('PATH')].compact.join(':'),
          'LC_ALL' => 'C', 'PERL_HASH_SEED' => '0', 'PERL_PERTURB_KEYS' => '0'
        }
        missing = %w[m4-gmp goldfinger sparc64-linux-gnu-as sparc64-linux-gnu-ld].reject do |tool|
          env.fetch('PATH').split(':').any? { |dir| File.executable?(File.join(dir, tool)) }
        end
        unless missing.empty?
          raise "missing #{missing.join(', ')}. Run tools/diagnostics/build PREFIX and set CIRCT_T1_TOOLS=PREFIX"
        end

        args = ['perl', "#{root}/#{MIDAS}/bin/midas", '-project=OpenSPARCT1', "-config=#{root}/#{LIB}/midasconfig.pl",
                '-mmu=niagara', "-diag_root=#{root}", '-DCIOP', '-DFAST_BOOT', *@profile.fetch(:args),
                # GNU as names Sun's hyperprivileged register 31 %hstick_cmpr.
                '-Dhsys_tick_cmpr=hstick_cmpr', '-as_cmd=sparc64-linux-gnu-as', '-ld_cmd=g_ld',
                '-m4_cmd=m4-gmp', '-cpp_cmd=bw_cpp', '-force_build', '-build_threads=1', '-nocleanup', '-v=3', 'diag.s']
        log, status = Open3.capture2e(env, *args, chdir: scratch)
        raise "Midas failed (#{status})\n#{log.lines.last(25).join}" unless status.success?
      end

      def publish(scratch, output, metadata)
        parent = File.dirname(output)
        FileUtils.mkdir_p(parent)
        Dir.mktmpdir('.t1-', parent) do |staging|
          bundle = File.join(staging, 'diagnostic')
          Dir.mkdir(bundle)
          Artifact::FILES.each { |file| FileUtils.cp(File.join(scratch, file), bundle) }
          File.write(File.join(bundle, MANIFEST), JSON.pretty_generate(metadata) + "\n")
          File.rename(bundle, output)
        end
      end
    end
  end
end
