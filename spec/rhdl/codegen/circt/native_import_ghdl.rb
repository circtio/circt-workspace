# frozen_string_literal: true

# Exercise native GHDL argument handling even where the optional executable
# isn't installed. The positive and negative fixtures also run on real GHDL.
module NativeImportGhdl
  def with_ghdl
    return yield if HdlToolchain.which('ghdl')

    Dir.mktmpdir('ghdl-adapter') do |dir|
      tool = File.join(dir, 'ghdl')
      File.write(tool, <<~'SH')
        #!/bin/sh
        set -eu
        for arg in "$@"; do
          case "$arg" in
            --workdir=*) workdir="${arg#--workdir=}" ;;
          esac
          last="$arg"
        done
        case "$1" in
          -a) grep -qi 'end entity' "$last" && cp "$last" "$workdir/leaf.vhd" || exit 1 ;;
          --synth) grep -qi 'architecture' "$workdir/leaf.vhd" && echo 'module leaf; endmodule' || exit 1 ;;
          *) exit 1 ;;
        esac
      SH
      File.chmod(0o755, tool)
      previous = ENV.fetch('PATH')
      begin
        ENV['PATH'] = "#{dir}#{File::PATH_SEPARATOR}#{previous}"
        yield
      ensure
        ENV['PATH'] = previous
      end
    end
  end
end
