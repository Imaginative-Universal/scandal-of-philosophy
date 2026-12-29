# Links a reference to another place in the same entry: "section 3.2", "thesis 6", "clause (c)",
# "premise K", "A1". It works on the finished pages, so entries need no markup. Section numbers and
# the arguments of a disputed question are found without help. The rest comes from _data/labels.yml,
# which says where each entry states what it numbers.
#
# A label is linked once in each paragraph, with the text it stands for as a rollover note, and not
# in the paragraph that states it. To see every link with its context, and the references that found
# no target, build with LABELS_REPORT=<file>.
module Labels
  CLOSED = %r{<(script|style|a|button|h[1-6]|blockquote|figure|figcaption|pre|code|sup)\b.*?</\1>|<span class="gloss.*?</span></span>}m
  END_OF_TEXT = %r{<section class="back (?:bibliography|other-internet-resources|sources)"|<h2 id="notes"|</article>}
  ORDINALS = %w[first second third fourth fifth sixth seventh].freeze
  PLURALS = { "thesis" => "theses" }.freeze
  # What may stand between the labels of "theses 1 to 5" or "sections 2, 3, and 4".
  JOIN = /, and |, or |, | and | or | to |[–-]/
  # A section number after one of these belongs to the work cited: "(1995: section 3)", "part I, section 4".
  CITED = /(?:\d{4}[a-z]?(?: \[[^\]]*\])?[:,;]|Ideas,|\b[Pp]art [IVX]+,)\s*\z/

  # Words that often go with a number or letter. One that is not linked goes into the report.
  UNKNOWN = /(?<![\w-])(?:[Tt]hes[ei]s|(?:[Cc]laim|[Pp]remise|[Ss]tep|[Aa]rgument|[Oo]bjection|[Ss]tatement|[Aa]ssumption|[Cc]ondition|[Cc]lause|[Pp]rinciple|[Pp]roposal|[Ss]ection)s?) (?:\(?\d{1,2}(?:\.\d+)?[a-z]?\)?|[A-HJ-Z]\d?|\([a-z]\))(?![\w])/

  Target = Struct.new(:url, :id, :note)
  # One kind of reference: what finds it, and what splits it into labels with their targets.
  Rule = Struct.new(:pattern, :only, :never, :find)

  module_function

  def plain(html) = html.gsub(/<[^>]+>/, "").gsub(/\s+/, " ").strip
  def simple(text) = text.tr("’“”", "'\"\"")
  def escape(text) = text.gsub(/&(?!#?\w+;)/, "&amp;").gsub("<", "&lt;")

  def shorten(text, limit = 330)
    return text if text.size <= limit
    cut = text[0, limit]
    stop = cut.rindex(/[.?!]["”’]? /)
    stop && stop > limit / 3 ? cut[0..stop] : "#{cut[/.*(?=\s)/m]} …"
  end

  # The part of a page from one heading to the next heading of the same or a higher level.
  def section(html, id)
    start = html =~ /<h([2-4]) id="#{Regexp.escape(id)}"/ or return
    level = $1
    body = html.index("</h#{level}>", start)
    stop = html.index(/<h[2-#{level}] |#{END_OF_TEXT}/, body) || html.size
    [body, stop]
  end

  # Where in the page each item of a set begins and ends.
  def blocks(html, id, items)
    from, to = section(html, id)
    return [] unless from
    text = html[from...to]
    if items.is_a?(Array)
      items.map do |words|
        all = []
        text.scan(%r{<(p|li)(?:\s[^>]*)?>.*?</\1>}m) { all << $~ }
        found = %i[start_with? include?].lazy.filter_map { |how| all.find { |m| simple(plain(m[0])).public_send(how, simple(words)) } }.first
        found && [from + found.begin(0), from + found.end(0), words]
      end
    else
      lists = []
      text.scan(%r{<(ol|ul)>.*?</\1>}m) { lists << [$~.begin(0), $~[0]] unless $~[0].include?('href="#') && $~[0] =~ /See also/ }
      start, list = lists[(items || 1) - 1]
      return [] unless list
      found = []
      list.scan(%r{<li(?:\s[^>]*)?>.*?</li>}m) { found << [from + start + $~.begin(0), from + start + $~.end(0)] }
      found
    end
  end

  # Gives the block that starts at "at" an id, and returns the id. A block keeps the id it has.
  def mark(page, at, id)
    tag = page[:html][at..][/\A<[^>]*>/]
    return $1 if tag =~ /\sid="([^"]+)"/
    page[:html].insert(at + tag.index(/[\s>]/), %( id="#{id}"))
    id
  end

  # { label => Target } for one line of labels.yml, whose items get ids in the page that has them.
  def targets(set, page, id)
    name, labels, part = set.values_at("name", "labels", "letters")
    (0...blocks(page[:html], id, set["items"]).size).each_with_object({}) do |i, found|
      label = labels ? labels[i] : (i + 1).to_s
      from, to, words = blocks(page[:html], id, set["items"])[i]
      next unless label && from
      whole = plain(page[:html][from...to])
      # Where only the opening words were given, the note starts from them.
      text = shorten(words ? whole[simple(whole).index(simple(words))..] : whole)
      text = text.sub(/\A\(?#{Regexp.escape(label)}[.)] /, "") if labels
      anchor = mark(page, from, "#{name || part || "label"}-#{label.downcase}")
      title = "#{name.capitalize} #{label}" if name
      title ||= label if labels && !text.start_with?(label)
      found[label] = Target.new(page[:url], anchor, "#{title}#{". " if title}#{text}")
      next unless part
      whole.scan(/\(([a-e])\)/).flatten.uniq.each do |letter|
        # The first "(a)" of the item is where the part is stated.
        page[:html][from...to] = page[:html][from...to].sub(/(?<!">)\(#{letter}\)/) { %(<span id="#{anchor}#{letter}">(#{letter})</span>) } unless page[:html].include?(%(id="#{anchor}#{letter}"))
        to = page[:html].index(%r{</(?:p|li)>}, from)
        found["#{label}#{letter}"] = Target.new(page[:url], "#{anchor}#{letter}", "#{title}#{", " if title}#{title ? part : part.capitalize} (#{letter}). #{text}")
      end
    end
  end

  def nouns(name)
    many = PLURALS[name] || "#{name}s"
    ->(word) { "[#{word[0].upcase}#{word[0]}]#{word[1..]}" }.then { |either| [either[name], either[many]] }
  end

  # Matches "thesis 6", and "theses 1 to 5" as a whole. The noun belongs to the first link.
  def after_noun(name, label)
    one, many = nouns(name)
    /(?<![\w-])(?:#{one} #{label}|#{many} #{label}(?:(?:#{JOIN})#{label})*)/
  end

  # The labels in a match, each with its place in it. The first takes the words before it.
  def split(text, label)
    found = []
    text.scan(label) { found << [$~.begin(0), $~.end(0), $~[0]] }
    found[0][0] = 0 if found.any?
    found
  end

  def rules_for_set(set, found)
    only, never = set["in"], set["not_in"]
    rules = []
    add = ->(pattern, &find) { rules << Rule.new(pattern, only, never, find) }
    name = set["name"]
    keys = found.keys.reject { |k| k =~ /\A\d+[a-e]\z/ }
    one_of = "(?:#{Regexp.union(keys.sort_by { |k| -k.size }).source})"
    if keys.any? && name
      label = set["labels"] ? /\(?#{one_of}\)?(?![\w.]*\w)/ : /#{one_of}(?:\([a-e]\))?(?![\w]|\.\d)/
      add.call(after_noun(name, label)) do |text|
        split(text.sub(/\A[[:alpha:]]+/) { " " * $&.size }, /\(?#{one_of}\)?(?:\([a-e]\))?/).map { |a, b, l| [a, b, found[l.delete("()")]] }
      end
    end
    if set["labels"]
      marked = keys.select { |k| k =~ /[A-Z]\d/ }
      add.call(/(?<![\w-])#{Regexp.union(marked)}(?![\w′*-])/) { |text| [[0, text.size, found[text]]] } if marked.any?
      add.call(/\((?:#{one_of})\)/) { |text| [[0, text.size, found[text.delete("()")]]] }
      bare = set["bare"]
# Not an initial, a word of one letter, or the label in front of its own statement.
      add.call(/(?<![\p{L}\p{N}\p{M}.’'(-])#{Regexp.union(bare)}(?![\p{L}\p{N}\p{M}’'*′)-]|\. [A-Z]\.| \d)/) { |text| [[0, text.size, found[text]]] } if bare
    end
    if set["ordinals"]
      words = ORDINALS.first(keys.size).join("|")
      noun = nouns(name).join("|")
      add.call(/\b(?:#{words})(?:(?:#{JOIN})(?:the )?(?:#{words}))* (?:#{noun})\b/) do |text|
        found_here = split(text, /#{words}/).map { |a, b, w| [a, b, found[(ORDINALS.index(w) + 1).to_s]] }
        found_here.last[1] = text.size
        found_here
      end
    end
    if set["letters"]
      add.call(/\([a-e]\)/) { |text| [[0, text.size, found["1#{text[1]}"]]] } if set["bare_letters"]
      home = found.keys.find { |k| k =~ /[a-e]\z/ }&.sub(/[a-e]\z/, "")
      letter = /\([a-e]\)/
      add.call(after_noun(set["letters"], letter)) { |text| split(text, letter).map { |a, b, l| [a, b, found["#{home}#{l[1]}"]] } } if home
    end
    rules
  end

  # The headings of a page by number, such as "3.2", or by argument, such as "A1".
  def headings(page)
    page[:html].scan(%r{<h[23] id="([^"]+)"[^>]*>(.*?)</h[23]>}m).each_with_object({}) do |(id, title), all|
      text = plain(title)
      all[$1] = Target.new(page[:url], id, text) if text =~ /\A(\d+(?:\.\d+)?|[AN]\d)\.? /
    end
  end

  def rules(page, sets, pages, claims, problems)
    all = []
    heads = headings(page)
    number = /\d+(?:\.\d+)?(?!\d|[a-z])/
    foreign = sets.flat_map { |s| s["sections_of_another_work"] || [] }
    all << Rule.new(after_noun("section", number), nil, foreign, ->(text) { split(text, number).map { |a, b, n| [a, b, heads[n]] } })
    arguments = heads.keys.grep(/\A[AN]/)
    all << Rule.new(/(?<![\w-])#{Regexp.union(arguments)}(?![\w′*-])/, nil, nil, ->(text) { [[0, text.size, heads[text]]] }) if arguments.any?
    sets.each do |set|
      if set["words"]
        target = heads.values.find { |t| t.id == set["to"] }
        problems << "#{page[:slug]}: there is no section ##{set["to"]}" unless target
        all << Rule.new(/#{Regexp.escape(set["words"])}/, set["in"], set["not_in"], ->(text) { [[0, text.size, target]] }) if target
      elsif set["ledger"]
        numbers = set["only"] ? "(?:#{set["only"].join("|")})" : '\d+'
        all << Rule.new(/(?<![\w-])[Cc]laim #{numbers}(?!\d|\.\d)/, set["in"], set["not_in"],
                        ->(text) { [[0, text.size, claims["#{set["ledger"]}-c#{text[/\d+/]}"]]] })
      elsif set["at"]
        id, slug = set["at"].split("#").reverse
        home = pages[slug || page[:slug]] or next
        found = targets(set, home, id)
        want = set["labels"]&.size || (set["items"].is_a?(Array) ? set["items"].size : 1)
        problems << "#{page[:slug]}: the #{set["name"] || "label"} items in ##{id} were not all found" if found.keys.count { |k| k !~ /\d[a-e]\z/ } < want - Array(set["labels"]).count(nil)
        all.concat(rules_for_set(set, found))
      end
    end
    all
  end

  # Puts the links into one page. "report" gets every reference, linked or not.
  def link(page, rules, tables, report)
    start = page[:html].index('<div class="preamble">') or return
    stop = page[:html].index(END_OF_TEXT, start) || page[:html].size
    held = []
    path = []
    seen = {}
    quote = 0
    inside = nil
    cell = false
    body = page[:html][start...stop].gsub(/#{CLOSED}|<[^>]*>|[^<]+/m) do |piece|
      if piece.start_with?("<")
        if piece =~ /\A<h([2-6]) id="([^"]+)"/
          path = path.first($1.to_i - 2) << $2
        elsif piece =~ %r{\A</?(p|li|td|th|dt|dd|div|summary)\b}
          seen = {} unless piece =~ %r{\A</?td}
          quote = 0
          inside = piece[/\sid="([^"]+)"/, 1] || (piece.start_with?("</") ? nil : inside)
          cell = piece.start_with?("<td")
        elsif piece =~ /\A<section class="back ledger/ then path = ["results-and-problems"]
        elsif piece =~ /\A<section class="back positions/ then path = ["positions"]
        end
        path = [$1] if piece =~ /<h2 id="([^"]+)"/
        next piece
      end
      hits = []
      rules.each do |rule|
        next if rule.only && (rule.only & path).empty?
        next if rule.never && (rule.never & path).any?
        piece.scan(rule.pattern) { hits << [$~.begin(0), -$~[0].size, $~[0], rule] }
      end
      if cell && tables && piece =~ /\A\s*(\d[a-e]?)\. / && tables[$1]
        hits << [$~.begin(1), -$1.size, $1, Rule.new(nil, nil, nil, ->(text) { [[0, text.size, tables[text]]] })]
      end
      cell = false
      out = +""
      at = 0
      hits.sort_by { |h| h[0, 2] }.each do |from, size, text, rule|
        next if from < at
        before = piece[0...from]
        next if rule.pattern.to_s.include?("[Ss]ection") && before =~ CITED
        # In the ledger, "(M1)" stands after a full statement of what it labels.
        next if path.include?("results-and-problems") && "#{"(" if before.end_with?("(")}#{text}" =~ /\A\((?![AN]\d)[A-Z]\d?\)?\z/
        # "K: I know something" is the statement itself.
        next if text.size < 3 && before.strip.empty? && piece[from + text.size] == ":"
        next if (quote + before.count("“") - before.count("”")).positive?
        found = rule.find.call(text)
        done = 0
        linked = +""
        found.each do |a, b, target|
          known = target && !(inside && target.id.sub(/(?<=\d)[a-e]\z/, "") == inside) && !(target.url == page[:url] && path.include?(target.id))
          context = "#{path.last} | #{piece[[from - 50, 0].max...from]}[#{text[a...b]}]#{piece[(from + b), 40]}".gsub(/\s+/, " ")
          report << [page[:slug], target ? "#{target.id}#{" (same place)" unless known}" : nil, context]
          linked << text[done...a]
          if known && !seen[[target.url, target.id, target.note]]
            seen[[target.url, target.id, target.note]] = true
            page[:count] += 1
            note = "label-#{page[:count]}"
            linked << %(<span class="gloss term"><a href="#{target.url if target.url != page[:url]}##{target.id}" aria-describedby="#{note}">#{text[a...b]}</a><span role="tooltip" id="#{note}">#{target.note}</span></span>)
          else
            linked << text[a...b]
          end
          done = b
        end
        out << piece[at...from] << linked << text[done..]
        at = from + text.size
      end
      piece[at..].scan(UNKNOWN) { $`.match?(CITED) || report << [page[:slug], nil, "#{path.last} | #{piece[[at + $~.begin(0) - 50, 0].max, 120]}".gsub(/\s+/, " ")] }
      quote += piece.count("“") - piece.count("”")
      out << piece[at..]
    end
    page[:html][start...stop] = body
  end

  def run(site)
    data = site.data["labels"] || {}
    docs = site.collections["entries"].docs.reject { |d| d.data["status"] == "placeholder" }
    docs += site.pages.select { |p| p.data["kind"] == "essay" }
    base = site.config["baseurl"].to_s.chomp("/")
    pages = docs.to_h do |d|
      slug = d.data["slug"] || File.basename(d.name, ".*")
      [slug, { slug: slug, url: base + d.url, html: d.output, doc: d, count: 0 }]
    end
    claims = docs.flat_map { |d| Array(d.data["claims"]).map { |c| [c["id"], Target.new(base + d.url, c["id"], escape(shorten(c["claim"].to_s.gsub(/\s+/, " "))))] } }.to_h
    problems, report = [], []
    (data.keys - pages.keys).each { |slug| problems << "there is no entry #{slug}" }
    # Every item gets its id before any link is made, because one entry can use another's labels.
    rules = pages.transform_values { |page| rules(page, data[page[:slug]] || [], pages, claims, problems) }
    pages.each_value do |page|
      set = (data[page[:slug]] || []).find { |s| s["tables"] }
      if set
        id, slug = set["at"].split("#").reverse
        tables = targets(set, pages[slug || page[:slug]], id)
      end
      link(page, rules[page[:slug]], tables, report)
      page[:doc].output = page[:html]
      page[:doc].output = page[:html].sub("</body>") { Gloss::SCRIPT + "</body>" } if page[:count].positive? && !page[:html].include?(Gloss::SCRIPT)
    end
    problems.each { |p| Jekyll.logger.warn "Labels:", p }
    raise "Labels: _data/labels.yml names a place that its entry does not have" if problems.any? && ENV["CI"]
    Jekyll.logger.info "Labels:", "#{pages.values.sum { |p| p[:count] }} references inside entries"
    File.write(ENV["LABELS_REPORT"], report.map { |slug, id, context| "#{slug}\t#{id || "NO TARGET"}\t#{context}" }.join("\n")) if ENV["LABELS_REPORT"]
  end
end

# Before crosslinks.rb, which reads the finished text.
Jekyll::Hooks.register(:site, :post_render, priority: :high) { |site| Labels.run(site) } if defined?(Jekyll)
