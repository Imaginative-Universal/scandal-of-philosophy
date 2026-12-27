# Adds a mark taken from a file's contents to its address, as in film.mp4?v=1a2b3c4d.
# When the file is replaced under the same name the address changes, so browsers fetch the new one.
require 'digest'

module Fingerprint
  SEEN = {}

  def fingerprint(path)
    file = File.join(@context.registers[:site].source, path)
    return path unless File.file?(file)
    SEEN[[file, File.mtime(file)]] ||= Digest::MD5.file(file).hexdigest[0, 8]
    "#{path}?v=#{SEEN[[file, File.mtime(file)]]}"
  end
end

Liquid::Template.register_filter(Fingerprint)
