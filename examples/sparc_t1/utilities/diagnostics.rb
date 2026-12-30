# frozen_string_literal: true

require 'digest'
require 'fileutils'
require 'json'
require 'open3'
require 'tmpdir'
require_relative 'source'
require_relative 'output'
require_relative 'diagnostics/memory'
require_relative 'diagnostics/witness'
require_relative 'diagnostics/artifact'
require_relative 'diagnostics/builder'

module SparcT1
  # Original chip8 assembly inputs. Project and group arguments come from
  # tools/src/sims/chip8.config and verif/diag/chip8.diaglist. No SAS or Vera.
  module Diagnostics
    DEFAULTS = %w[red_pcr_pic:chip8_mini tso_fs8cvs:chip8].freeze
    PROFILES = {
      'red_pcr_pic:chip8_mini' => {
        source: 'arch/prm/rst/red/red_pcr_pic.s', registry: 'assembly/arch/prm/rst/red/diag_list_red',
        max_cycle: 100_000, mask: 1, args: [],
        fingerprint: '0016a824b1d4aedfc3d5898c4fe004205234ededab8db54bb20db0ed610d6916'
      },
      'red_tlb:chip8_mini' => {
        source: 'arch/prm/rst/red/red_tlb.s', registry: 'assembly/arch/prm/rst/red/diag_list_red',
        max_cycle: 500_000, mask: 1, args: [],
        fingerprint: '431c0242ea80ae98242795a84c587fe2cdf96797ef604214291c5b4cfb7527fc'
      },
      'fitod_rnd_near:chip8_full' => {
        source: 'arch/fp/tst2s/fitod_rnd_near.s', registry: 'cmp_basic.diaglist',
        scratch: 0xc1e0_0000_0000_0000,
        max_cycle: 500_000, mask: 1, args: %w[-DSYNC_THREADS],
        fingerprint: '9d351aa51d62e1ca655ead15c29ea6648bd7e11416e284fd0b815958aaa62c61'
      },
      'fitos_rnd_near:chip8_full' => {
        source: 'arch/fp/tst2s/fitos_rnd_near.s', registry: 'cmp_basic.diaglist',
        scratch: 0xcf00_0000_0000_0000,
        max_cycle: 500_000, mask: 1, args: %w[-DSYNC_THREADS],
        fingerprint: '06d51a313d8fc14b0ad4a99436efe6838ec5a26dbb559a17bbb023c9e1d34d9e'
      },
      'tso_fs8cvs:chip8' => {
        source: 'tso_diags/tso_false_sharing_8c_veryshort.s', registry: 'cmp8_tso_basic.diaglist',
        max_cycle: 3_000_000, mask: 0xffff_ffff, args: %w[-DSYNC_THREADS -DTHREAD_COUNT=32 -allow_tsb_conflicts],
        fingerprint: '8575205c37692976bb17637422f53a65a493aa464d537ffcd2aa6d62b41009b9'
      }
    }.freeze
    MANIFEST = 'diagnostic.json'

    def self.profile(name)
      PROFILES.fetch(name) { raise ArgumentError, "unknown chip8 diagnostic #{name.inspect}" }
    end

    def self.build(name, out_dir:, tools: ENV['CIRCT_T1_TOOLS'])
      Builder.new(name, tools).build(File.expand_path(out_dir))
    end

    def self.load(dir)
      manifest = JSON.parse(File.binread(File.join(dir, MANIFEST)))
      raise ArgumentError, 'invalid diagnostic manifest' unless manifest.is_a?(Hash) && manifest.key?('name')

      artifact = Artifact.new(manifest.fetch('name'), dir)
      raise ArgumentError, 'stale or inconsistent diagnostic manifest' unless artifact.metadata.eql?(manifest)

      artifact
    end
  end
end
