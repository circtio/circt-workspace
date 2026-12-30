# frozen_string_literal: true

module SparcT1
  module Physical
    # Thread each driving pad up Sun's named port connections. Some "output"
    # pads also have receivers (impedance calibration), and some "input" pads
    # have boundary-scan drivers. Follow drivers, not just inout declarations.
    class Pads
      TOP = 'OpenSPARCT1'
      DTL = %w[bw_io_dtl_drv bw_io_dtl_drv_zctl bw_io_hstl_drv].freeze
      DDR = %w[bw_io_ddr_pad_txrx bw_io_ddr_pad_txrx_zctl bw_io_ddr_mclk_txrx].freeze
      SENSE = %w[VDD_SENSE VSS_SENSE].freeze
      # Sun declares these as outputs but the boundary-scan cells also
      # sense the package pin. Resolve their pulls outside the chip.
      JBUS_READBACK = %w[J_PACK0 J_PACK1 J_REQ0_OUT_L J_REQ1_OUT_L J_ERR].freeze
      COMMENT = %r{/\*.*?\*/|//[^\n]*}m
      PIN = /^\s*(input|output|inout)\s+(\[[^\]]+\]\s*)?(\w+)\s*;/
      MODULE = /\bmodule\s+(\w+)\b/
      CONNECTION = /\.(\w+)\s*\(([^()]*)\)/
      SUFFIXES = %w[out oe invalid].freeze
      CACHE = ObjectSpace::WeakKeyMap.new

      def self.for(source)
        CACHE[source] ||= new(source)
      end

      def self.applies?(path)
        path.match?(%r{/iop/(?:pads/.+|analog/(?:bw_ctu_pad_cluster|bw_temp_diode)/.+|rtl/iop)\.v\z})
      end

      def initialize(source)
        # Each chip8 pad file contains a single, non-ANSI module.
        modules = {}
        source.files.each do |path|
          next unless self.class.applies?(path)

          body = normalize(source.read(path)).gsub(COMMENT, ' ')
          name = body[MODULE, 1]
          raise "Missing pad module in #{path}" unless name

          modules[name] = body
        end
        @instance = /\b(#{Regexp.union(modules.keys)})\s+\w+\s*(?:\[[^\]]+\])?\s*\([^;]*\)\s*;/m
        @directions = modules.transform_values { |body| body.scan(PIN).to_h { |dir, _, name| [name, dir] } }
        @drivers = modules.transform_values { [] }
        (DDR + DTL).each { |name| @drivers.fetch(name) << 'pad' }
        @drivers.fetch(TOP).concat(SENSE)
        trace_drivers(modules)
      end

      def prepare(text, record)
        body = normalize(text)
        type = body.gsub(COMMENT, ' ')[MODULE, 1]
        body = split_ports(type, body)
        body = split_calls(body)
        body = leaf(type, body)
        if body != text
          record.call(:pad, 'Separate receiver, drive, enable and invalid control through named chip8 pad connections')
          record.call(:pad, 'Move JBus package readback and weak pulls to the external board') if type == TOP
        end
        body
      end

      private

      # These are separate scalar port names in the physical netlist, not
      # actual part selects. Give them stable names before tracing vectors.
      def normalize(body)
        body = body.gsub(/\\(\w+)\[(\d+)\](?=\s)/, '\1_pin_\2')
        # The JBus spare control pins would otherwise collide with signals
        # introduced by splitting the physical "spare" bus.
        if body.include?('bw_io_dtl_pad_r3')
          body = body.gsub(/\bspare_(in|out)\b/, 'spare_core_\1')
        end
        body
      end

      def trace_drivers(modules)
        edges = []
        modules.each do |parent, body|
          body.scan(@instance) do |(child)|
            Regexp.last_match[0].scan(CONNECTION) { |pin, arg| edges << [parent, child, pin, arg] }
          end
        end
        loop do
          changed = false
          edges.each do |parent, child, pin, arg|
            next unless @drivers.fetch(child).include?(pin)

            arg.scan(/\b[a-zA-Z_]\w*/) do |net|
              raise "Unknown pin #{parent}.#{net} driven by #{child}.#{pin}" unless @directions.fetch(parent).key?(net)
              next if @drivers.fetch(parent).include?(net)

              @drivers.fetch(parent) << net
              changed = true
            end
          end
          break unless changed
        end
      end

      def driver?(type, pin)
        DTL.include?(type) && pin == 'pad'
      end

      def split?(type, pin)
        @drivers.fetch(type).include?(pin) || (type == TOP && @directions.fetch(type)[pin] == 'inout')
      end

      def receiver(type, pin)
        return if driver?(type, pin)
        return pin if @directions.fetch(type).fetch(pin) == 'input'
        return pin if type == TOP && @directions.fetch(type).fetch(pin) == 'output'

        "#{pin}_in"
      end

      def suffixes(type, name)
        # Keep the post-mux delay pair on the same lane through all the
        # permutations and split concatenations used by Sun's DDR banks.
        if name.match?(/\Adram\d?_dqs(?:_pin_\d+)?\z/i) || (name == 'dqs_pad' && type.start_with?('bw_io_ddr_6sig_x'))
          SUFFIXES + %w[delay_src delayed]
        else
          SUFFIXES
        end
      end

      def split_ports(type, body)
        body = body.sub(/(\bmodule\s+\w+\s*\()(.*?)(\)\s*;)/m) do
          head, args, tail = Regexp.last_match.captures
          args = args.gsub(Regexp.union(COMMENT, /\b\w+\b/)) do |name|
            next name unless split?(type, name)

            readback = "#{name}_in" if type == TOP && JBUS_READBACK.include?(name)
            [receiver(type, name), readback, *suffixes(type, name).map { |s| "#{name}_#{s}" }].compact.join(', ')
          end
          head + args + tail
        end
        body.gsub(PIN) do |line|
          direction, width, name = Regexp.last_match.captures
          next line.sub('inout', 'input') unless split?(type, name)

          width = "#{width.strip} " if width
          read = receiver(type, name)
          decl = suffixes(type, name).map do |s|
            "#{s == 'delayed' ? 'input' : 'output'} #{width}#{name}_#{s};"
          end
          if read == name
            decl << line.strip
            if type == TOP && JBUS_READBACK.include?(name)
              decl << "input #{width}#{name}_in;" << "assign #{name} = #{name}_in;"
            elsif direction == 'output'
              decl << "assign #{name} = #{name}_out & #{name}_oe;"
            end
          elsif read
            decl << "input #{width}#{read};" << "wire #{width}#{name};" << "assign #{name} = #{read};"
          end
          if type == TOP && SENSE.include?(name)
            decl << "assign #{name}_oe = 1'b1;" << "assign #{name}_invalid = 1'b0;"
          elsif type == TOP && !@drivers.fetch(type).include?(name)
            SUFFIXES.each { |s| decl << "assign #{name}_#{s} = 0;" }
          end
          "\n#{decl.join("\n")}"
        end
      end

      def split_calls(body)
        body.gsub(Regexp.union(COMMENT, @instance)) do |call|
          child = Regexp.last_match[1]
          next call unless child

          call.gsub(Regexp.union(COMMENT, CONNECTION)) do |binding|
            name, expr = Regexp.last_match.captures
            next binding unless @drivers.fetch(child).include?(name)
            expr = expr.gsub(COMMENT, ' ')
            raise "Unexpected pad connection #{binding}" unless expr.match?(/\A[\w\s{},:\[\]]+\z/)

            pin = receiver(child, name)
            read = expr.gsub(/\b[a-zA-Z_]\w*/) { |net| JBUS_READBACK.include?(net) ? "#{net}_in" : net }
            ports = pin ? [".#{pin}(#{read})"] : []
            suffixes(child, name).each do |suffix|
              targets = expr.gsub(/\b[a-zA-Z_]\w*/) { |net| "#{net}_#{suffix}" }
              ports << ".#{name}_#{suffix}(#{targets})"
            end
            ports.join(', ')
          end
        end
      end

      def leaf(type, body)
        if type == TOP
          # The split declarations also assign the receiver wires. Only
          # move Sun's constant drivers onto their external drive pins.
          SENSE.reduce(body) do |text, name|
            Physical.replace(text, /assign\s+#{name}\s*=(?=\s*1'b[01];)/, "assign #{name}_out =")
          end
        elsif DDR.include?(type)
          body.sub("assign pad = oe ? data : 1'bz;", <<~SV)
            assign pad_out = data;
            assign pad_oe = oe;
            assign pad_invalid = 1'b0;
          SV
        elsif DTL.include?(type)
          # Both DTL strengths drive low. 011 is high-Z, 111 drives high.
          # The HSTL cell lacks the 25-ohm option. Only bw_io_dtl_drv (not
          # the Z-control variant) actively pulls up during power-on reset.
          ohms = type == 'bw_io_hstl_drv' ? "1'b1" : '(sel_data_n ? bsr_dn25_l : pad_dn25_l)'
          power_up = type == 'bw_io_dtl_drv' ? "1'b1" : "1'b0"
          body.sub(%r{reg /\*4value\*/.*?(?=endmodule)}m, <<~SV)
            wire up = sel_data_n ? bsr_up : pad_up;
            wire down_l = sel_data_n ? bsr_dn_l : pad_dn_l;
            wire down25_l = #{ohms};
            wire low = ~up & ~down_l;
            wire high = up & down_l & down25_l;
            assign pad_out = por ? #{power_up} : high;
            assign pad_oe = por ? #{power_up} : high | low;
            assign pad_invalid = ~por & ((up & ~down_l) | (down_l & ~down25_l));
          SV
        else
          body
        end
      end
    end
  end
end
