# frozen_string_literal: true

require 'digest'
require 'json'

module SparcT1
  module Simulator
    Build = Struct.new(:paths, :hashes) do
      def verified_path(profile)
        file = paths.fetch(profile)
        unless File.file?(file) && File.executable?(file) && Digest::SHA256.file(file).hexdigest == hashes.fetch(profile.to_s)
          raise "Missing or changed binary #{file}"
        end
        file
      end

      def verify!
        paths.each_key { |profile| verified_path(profile) }
        self
      end
    end
    STAGES = { 'firrtl' => 'fir', 'mlir' => 'mlir', 'system_verilog' => 'sv' }.freeze
    ROLES = %i[reference raised].freeze
    module_function

    # Use sorted relative names so a build can move between machines. Include
    # only executable Ruby sources in the input identity, never the reports.
    def tree_digest(root, pattern = '**/*')
      entries = Dir.glob(pattern, base: root).sort.filter_map do |name|
        path = File.join(root, name)
        [name, Digest::SHA256.file(path).hexdigest] if File.file?(path)
      end
      raise "No build inputs in #{root}" if entries.empty?

      Digest::SHA256.hexdigest(JSON.generate(entries))
    end

    def build_inputs(input_dir)
      { 'ruby' => tree_digest(input_dir, '**/*.rb'), 'harness' => tree_digest(File.join(ROOT, 'simulation')) }
    end

    def staged_reference(dir)
      { 'staged_reference' => tree_digest(File.join(dir, 'chip8')) }
    end

    def exported_sources(dir)
      STAGES.transform_values do |ext|
        Digest::SHA256.file(File.join(dir, "#{Source::TOP}.#{ext}")).hexdigest
      end
    end

    def artifacts(root)
      hashes = staged_reference(File.join(root, 'reference')).merge(exported_sources(File.join(root, 'export')))
      ROLES.each { |role| hashes[role.to_s] = Digest::SHA256.file(File.join(root, role.to_s, 'VT1')).hexdigest }
      hashes
    end

    def record_build(root, inputs, compiled)
      raise 'Chip8 artifacts changed during the build' unless compiled == artifacts(root)

      hashes = inputs.merge(compiled)
      validate_hashes!(hashes)
      File.write(File.join(root, 'sha256.json'), JSON.pretty_generate(hashes) + "\n", mode: 'wx')
      binaries(root)
    end

    def validate_hashes!(hashes)
      required = %w[ruby harness staged_reference] + STAGES.keys + ROLES.map(&:to_s)
      unless hashes.is_a?(Hash) && required.all? { |key| hashes[key].is_a?(String) && hashes[key].match?(/\A\h{64}\z/) }
        raise ArgumentError, 'Missing or invalid chip8 build hashes'
      end
      raise ArgumentError, 'Expected distinct reference and raised binaries' if hashes['reference'] == hashes['raised']
    end

    def binaries(root)
      hashes = JSON.parse(File.read(File.join(root, 'sha256.json')))
      validate_hashes!(hashes)
      paths = ROLES.to_h { |profile| [profile, File.expand_path(File.join(profile.to_s, 'VT1'), root).freeze] }
      Build.new(paths.freeze, hashes.transform_values(&:freeze).freeze).freeze.verify!
    end
  end
end
