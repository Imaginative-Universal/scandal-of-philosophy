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

  # The running time of an MP4 file, as in 3:07, read from its movie header.
  def film_length(path)
    file = File.join(@context.registers[:site].source, path)
    return '' unless File.file?(file)
    data = File.binread(file)
    at = data.index('mvhd') or return ''
    scale, length = data.getbyte(at + 4) == 1 ? data[at + 24, 12].unpack('NQ>') : data[at + 16, 8].unpack('NN')
    seconds = length / scale
    format('%d:%02d', seconds / 60, seconds % 60)
  end
end

Liquid::Template.register_filter(Fingerprint)
