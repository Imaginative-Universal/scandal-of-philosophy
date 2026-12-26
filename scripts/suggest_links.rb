# Keeps the links between entries up to date. It reads _data/terms.yml, _data/connections.yml
# and the entries, and prints a report in Markdown:
#   - mistakes: a term or connection that names a section its entry does not have
#   - pairs of sections in different entries that share much vocabulary and are not linked
#   - phrases that one entry sets in italics and others use, which may deserve a place in terms.yml
#   - sections that nothing connects to the rest of the encyclopedia
#
# Usage: ruby scripts/suggest_links.rb            the whole report
#        ruby scripts/suggest_links.rb truth      only what concerns one entry, such as a new one
#        ruby scripts/suggest_links.rb --check    only the mistakes
# It exits with an error if there are mistakes. The rest are suggestions for someone to judge.
require "date"
require_relative "../_plugins/crosslinks"

PAIRS = 25        # pairs to print
ALIKE = 0.2       # how alike two sections must be, from 0 to 1
SHORT = 80        # sections with fewer words than this are not compared
PHRASE_ENTRIES = 3 # entries that must use a phrase
COMMON = %w[of to for on in by with me us them it this that which how what not and or is are]

Section = Struct.new(:entry, :id, :title, :text) do
  def key = "#{entry}##{id}"
end

root = File.expand_path("..", __dir__)
load_yaml = ->(file) { YAML.safe_load(File.read("#{root}/#{file}", encoding: "UTF-8"), permitted_classes: [Date]) }
only = ARGV.find { |a| !a.start_with?("-") }
sections, texts = [], {}
Dir["#{root}/_entries/*.md"].sort.each do |file|
  slug = File.basename(file, ".md")
  _, front, body = File.read(file, encoding: "UTF-8").split(/^---\s*$\n?/, 3)
  next if front =~ /^status: placeholder/
  body = body.split(/^## Bibliography/).first.gsub(/^\[\^[^\]]+\]:.*$/, "")
  texts[slug] = body
  body.split(/^(?=\#{2,4} )/).each do |chunk|
    sections << Section.new(slug, $2, $1, chunk.lines.drop(1).join) if chunk =~ /\A#+ +(.+?)\s*\{#([\w-]+)\}/
  end
end
abort "There is no entry #{only.inspect}" if only && !texts[only]

terms = load_yaml.("_data/terms.yml")
data = load_yaml.("_data/connections.yml")
connections, declined = data["connections"] || [], data["declined"] || []

mistakes = Crosslinks.problems(terms, connections, sections.group_by(&:entry).transform_values { |l| l.map(&:id) })
if mistakes.any?
  puts "## Links that lead nowhere or are incomplete", "", mistakes.map { |m| "- #{m}" }, ""
end
if ARGV.include?("--check")
  puts "#{terms.size} terms and #{connections.size} connections, #{mistakes.size} mistakes"
  exit mistakes.empty?
end

# Which sections are joined already, by a connection or by a link in the text.
joined = Hash.new { |h, k| h[k] = {} }
join = ->(a, b) { joined[a][b] = joined[b][a] = true }
connections.each { |c| join.(*c["between"]) }
sections.each { |s| s.text.scan(/\]\(([a-z][a-z-]*#[\w-]+)\)/).flatten.each { |target| join.(s.key, target) } }
declined.each { |pair| join.(*pair) }

# Words weigh more the fewer sections use them, and each section's weights are scaled to length 1.
words = ->(text) { text.gsub(/\]\([^)]*\)/, "").downcase.scan(/\p{L}{4,}/) }
bags = sections.to_h { |s| [s, words.("#{s.title} #{s.text}").tally] }.select { |_, bag| bag.values.sum > SHORT }
spread = bags.values.flat_map(&:keys).tally
postings = Hash.new { |h, k| h[k] = [] }
bags.each do |s, bag|
  weights = bag.select { |w, _| spread[w] > 1 }.to_h { |w, n| [w, (1 + Math.log(n)) * Math.log(bags.size.to_f / spread[w])] }
  length = Math.sqrt(weights.values.sum { |x| x * x })
  weights.each { |w, x| postings[w] << [s, x / length] }
end
alike = Hash.new(0.0)
postings.each_value do |list|
  next if list.size > bags.size / 8   # words this common add little, and take most of the time
  list.each_with_index do |(a, x), i|
    list.drop(i + 1).each { |b, y| alike[[a, b]] += x * y if a.entry != b.entry && (only.nil? || only == a.entry || only == b.entry) }
  end
end
pairs = alike.select { |(a, b), score| score >= ALIKE && !joined[a.key][b.key] }.sort_by { |_, score| -score }
puts "## Sections that may illuminate each other", ""
puts "#{pairs.size} pairs share much of their vocabulary and are not linked. The closest#{" are" if pairs.any?}:", "" if pairs.any?
puts "None found." if pairs.empty?
pairs.first(PAIRS).each { |(a, b), score| puts format("- %.2f  %s (%s) and %s (%s)", score, a.key, a.title, b.key, b.title) }
puts "", "Add a pair with a reason to `_data/connections.yml`, or put it under `declined`.", ""

known = terms.map { |t| Crosslinks.pattern(t) }
phrases = texts.flat_map { |slug, body| body.scan(/(?<![*\w])\*([[:lower:]][\p{L}'’ -]{4,38})\*(?![*\w])/).flatten.map { |p| [p.downcase, slug] } }.uniq
candidates = phrases.group_by(&:first).filter_map do |phrase, _|
  # Single words are mostly stressed ones, except names of doctrines.
  next unless phrase.include?(" ") || phrase.end_with?("ism")
  next if phrase.split.intersect?(COMMON) || known.any? { |re| phrase =~ re }
  users = texts.select { |_, body| body =~ /(?<![\p{L}-])#{Regexp.escape(phrase)}s?(?![\p{L}-])/i }.keys
  [phrase, users] if users.size >= PHRASE_ENTRIES && (only.nil? || users.include?(only))
end
puts "## Phrases that may be terms", ""
puts candidates.sort_by { |p, u| [-u.size, p] }.map { |phrase, users| "- #{phrase}: #{users.join(", ")}" }.then { |l| l.empty? ? "None found." : l }
puts ""

mentioned = terms.flat_map { |t| [t["home"], *t["also"]] }
alone = sections.reject { |s| joined[s.key].any? || mentioned.include?(s.key) || s.text =~ /\]\([a-z][a-z-]*\)/ || !bags[s] }
alone = alone.select { |s| s.entry == only } if only
puts "## Sections with no connection to another entry", ""
puts alone.group_by(&:entry).map { |entry, list| "- #{entry} (#{list.size}): #{list.map(&:id).join(", ")}" }
exit mistakes.empty?
