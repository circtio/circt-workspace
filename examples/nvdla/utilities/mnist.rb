# frozen_string_literal: true

module NVDLA
  # A reference implementation in ordinary channel-major arrays. It never
  # reads the simulation trace to compute a feature or a class score.
  class Mnist
    def self.values(name)
      file = File.expand_path("../simulation/mnist/#{name}.inc", __dir__)
      File.read(file).strip.split(',').map { |v| Integer(v, 10) }.freeze
    end

    IMAGES = values(:images).each_slice(28 * 28).to_a.freeze
    INDICES = values(:indices)
    WEIGHTS = values(:weights)
    SHIFTS = values(:shifts)
    # Input side, kernel, stride, output channels, input, weights, output.
    PLAN = [
      [28, 5, 1, 8, 0, 0x8000, 0x2000],
      [24, 4, 2, 16, 0x2000, 0x9000, 0x4000],
      [11, 3, 1, 16, 0x4000, 0xa000, 0x5000],
      [9, 3, 2, 24, 0x5000, 0xb000, 0x6000],
      [4, 4, 1, 10, 0x6000, 0xc000, 0x7000]
    ].freeze

    class Stage
      attr_reader :output, :dst, :kernel

      def initialize(index, input, weights, mac: nil)
        @index = index
        @final = index == PLAN.size - 1
        @mac = mac if @final
        @input = input
        @width, @size, @stride, @channels, @src, @kernel, @dst = PLAN.fetch(index)
        @side = (@width - @size) / @stride + 1
        @shift = SHIFTS.fetch(index)
        n = @size * @size * @input.size
        @filters = weights.shift(n * @channels).each_slice(n).to_a
        @output = convolve
      end

      # Convert planar reference values to groups of eight adjacent lanes
      # only where the simulated memory interface is checked.
      def surfaces(planes)
        planes.each_slice(8).flat_map do |group|
          group.fill(Array.new(planes.first.size, 0), group.size...8).transpose.flatten
        end
      end

      def tensor
        surfaces(@output)
      end

      def inputs
        @inputs ||= begin
          bytes = @filters.each_slice(8).flat_map do |kernels|
            @input.size.times.each_slice(8).flat_map do |channels|
              (@size ** 2).times.flat_map do |tap|
                Array.new(8) do |k|
                  Array.new(8) do |c|
                    kernels[k] && channels[c] ? kernels[k][channels[c] * @size * @size + tap] : 0
                  end
                end.flatten
              end
            end
          end
          words = {}
          { @src => surfaces(@input), @kernel => bytes }.each do |addr, data|
            data.pack('c*').unpack('Q<*').each_with_index { |word, i| words[addr + 8 * i] = word }
          end
          words
        end
      end

      # Start with the unchanged direct-convolution controls. Independently
      # derive the pitches, sizes and strides for each engine from the maps.
      def settings
        cin = (@input.size + 7) / 8 * 8
        cout = (@channels + 7) / 8 * 8
        size = (@width - 1) * 0x10001
        result = (@side - 1) * 0x10001
        entries = cin / 8 * @width
        pitch = @side * 8
        bytes = cin * @size * @size * cout
        step = (@stride - 1) * 0x10001
        SETTINGS.merge(
          0x1004 => @index.even? ? 0x3ffffe : 0x3ffffd,
          0x903c => @side - 1, 0x9040 => @side - 1, 0x9044 => cout - 1, 0x9048 => @dst,
          0x9050 => pitch, 0x9054 => pitch * @side, 0x9058 => @final ? 1 : 18, 0x90c8 => @shift,
          0x301c => size, 0x3020 => cin - 1, 0x3024 => size, 0x3034 => @src, 0x3040 => @width * 8,
          0x3048 => @width * @width * 8, 0x3060 => entries - 1, 0x306c => bytes / cout - 1, 0x3070 => cout - 1,
          0x307c => @kernel, 0x3080 => bytes, 0x30b0 => step, 0x30b4 => 0,
          0x4014 => size, 0x4018 => cin - 1, 0x4024 => entries - 1, 0x402c => (@size - 1) * 0x10001,
          0x4030 => ((cout - 1) << 16) + cin - 1, 0x4034 => bytes, 0x403c => result, 0x4040 => cout - 1,
          0x4044 => @side * @side - 1, 0x4048 => @width - 1, 0x404c => step, 0x4054 => 0,
          0x7010 => result, 0x7014 => cout - 1, 0x7018 => @dst, 0x7020 => pitch, 0x7024 => pitch * @side
        )
      end

      private

      def convolve
        maps = Array.new(@channels) { [] }
        @side.times do |y|
          @side.times do |x|
            patch = @input.flat_map do |plane|
              @size.times.flat_map do |dy|
                plane.slice((y * @stride + dy) * @width + x * @stride, @size)
              end
            end
            @filters.each_with_index do |filter, k|
              sum = @mac ? @mac.dot(patch, filter) : filter.each_index.sum { |i| filter[i] * patch[i] }
              magnitude = (sum.abs + (1 << (@shift - 1))) >> @shift
              value = sum.negative? ? -magnitude : magnitude
              maps[k] << value.clamp(@final ? -128 : 0, 127)
            end
          end
        end
        maps
      end
    end

    attr_reader :stages

    def initialize(digit, mac: nil)
      raise ArgumentError, 'Expected a digit 0..9' unless digit.is_a?(Integer) && (0..9).cover?(digit)

      weights = WEIGHTS.dup
      maps = [IMAGES.fetch(digit).map { |v| v >> 1 }]
      @stages = PLAN.each_index.map do |index|
        stage = Stage.new(index, maps, weights, mac: mac)
        maps = stage.output
        stage
      end
      raise 'Unused MNIST parameters' unless weights.empty?
    end

    def scores
      @stages.last.output.map(&:first)
    end
  end
end
