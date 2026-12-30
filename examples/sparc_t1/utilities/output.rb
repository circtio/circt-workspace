# frozen_string_literal: true

require 'fileutils'
require_relative 'source'

module SparcT1
  # Stage, export and compare only write into fresh build directories.
  # Check the nearest existing parent before creating any directories.
  module Output
    REFERENCE = File.expand_path('../reference', __dir__)
    module_function

    def create(path, reference: nil)
      dir = check(path, reference: reference)
      FileUtils.mkdir_p(dir)
      dir
    end

    def check(path, reference: nil)
      dir = File.expand_path(path)
      if File.symlink?(dir) || (File.exist?(dir) && !(File.directory?(dir) && Dir.empty?(dir)))
        raise ArgumentError, "Choose a new or empty output directory, refusing to overwrite #{dir}"
      end
      parent = dir
      parent = File.dirname(parent) until File.exist?(parent)
      location = File.realpath(parent) + '/'
      [REFERENCE, Source::ROOT, reference].compact.uniq.each do |root|
        if (dir + '/').start_with?(File.expand_path(root) + '/') ||
           (File.directory?(root) && location.start_with?(File.realpath(root) + '/'))
          raise ArgumentError, 'Build outside the reference checkout'
        end
      end
      dir
    end
  end
end
