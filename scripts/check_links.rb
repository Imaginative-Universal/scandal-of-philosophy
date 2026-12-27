# Checks that every internal link in the built site leads to a page and, if it names one, a section.
# Usage: ruby scripts/check_links.rb _site /base-path
require "cgi"

root, base = ARGV[0], ARGV[1].to_s.chomp("/")
pages = Dir.glob("#{root}/**/*.html").to_h { |f| [f, File.read(f, encoding: "UTF-8")] }
ids = pages.transform_values { |html| html.scan(/\sid="([^"]+)"/).flatten }
broken = []
count = 0

pages.each do |file, html|
  html.scan(/\s(?:href|src|poster)="([^"]*)"/).flatten.map { |l| CGI.unescapeHTML(l) }.each do |link|
    next if link =~ /\A(?:[a-z]+:|\/\/)/i
    count += 1
    path, anchor = link.split("#", 2)
    path = path.sub(/\?v=\h+\z/, "")  # the mark from _plugins/fingerprint.rb
    if path.to_s.empty?
      target = file
    elsif path.start_with?("#{base}/")
      target = File.join(root, path.delete_prefix(base))
      target = File.join(target, "index.html") if File.directory?(target)
    else
      broken << "#{file}: #{link} (outside #{base}/)"
      next
    end
    if !File.file?(target)
      broken << "#{file}: #{link} (no such page)"
    elsif anchor && !anchor.empty? && !ids.fetch(target, []).include?(anchor)
      broken << "#{file}: #{link} (no such section)"
    end
  end
  ids[file].tally.each { |id, n| broken << "#{file}: id #{id} is used #{n} times" if n > 1 }
end

puts broken
puts "#{count} internal links in #{pages.size} pages, #{broken.size} problems"
exit 1 unless broken.empty?
