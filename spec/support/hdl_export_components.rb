# frozen_string_literal: true

module RHDL
  module ExportFixtures
    class Mux2 < CIRCT::Component
      input :a, width: 4
      input :b, width: 4
      input :sel
      output :y, width: 4
      behavior { y <= mux(sel, b, a) }
    end

    class Adder8 < CIRCT::Component
      input :a, width: 8
      input :b, width: 8
      output :sum, width: 8
      behavior { sum <= a.add_wrap(b) }
    end

    class Reg8 < CIRCT::SequentialComponent
      input :clk
      input :reset
      input :d, width: 8
      output :q, width: 8
      sequential clock: :clk, reset: :reset, reset_kind: :sync, reset_values: { q: 0 } do
        q <= d
      end
    end

    class Mux2Ref < RHDL::HDL::Component
      def setup_ports
        input :a, width: 4
        input :b, width: 4
        input :sel
        output :y, width: 4
      end

      def propagate
        out_set(:y, in_val(:sel) == 1 ? in_val(:b) : in_val(:a))
      end
    end

    class Adder8Ref < RHDL::HDL::Component
      def setup_ports
        input :a, width: 8
        input :b, width: 8
        output :sum, width: 8
      end

      def propagate
        out_set(:sum, (in_val(:a) + in_val(:b)) & 0xFF)
      end
    end

    class Reg8Ref < RHDL::HDL::Component
      def initialize(name = nil)
        @state = 0
        @last_clk = 0
        super(name)
      end

      def setup_ports
        input :clk
        input :reset
        input :d, width: 8
        output :q, width: 8
      end

      def propagate
        clk_val = in_val(:clk)
        if @last_clk == 0 && clk_val == 1
          @state = in_val(:reset) == 1 ? 0 : in_val(:d)
        end
        @last_clk = clk_val
        out_set(:q, @state)
      end
    end
  end
end
