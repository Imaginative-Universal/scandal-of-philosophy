# Links terms and sections across the entries. It works on the finished pages, so entries need no
# markup and a new entry is linked as soon as it is added. It does four things:
#
#   1. The first use of a term from _data/terms.yml in each numbered section of an entry (1, 2, 3)
#      becomes a link to the section that treats the term.
#   2. Each pair in _data/connections.yml becomes a "See also" line at the end of both sections.
#   3. A section that other entries link to in their text gets a list of those places.
#   4. The /terms/ page lists the terms and where each is used.
#
# A term or pair whose entry does not exist yet is skipped until the entry is added. One whose
# entry exists but lacks the section is reported, here and by scripts/suggest_links.rb.
require "yaml"

module Crosslinks
  # Text where a term is never linked: headings, links, quotations, tables, code, rollover notes,
  # and words in italics that open a paragraph, which label it.
  CLOSED = %r{<(script|style|a|button|table|h[1-6]|blockquote|figure|figcaption|pre|code|sup|strong)\b.*?</\1>|(?<=<p>)<em>.*?</em>|<span class="gloss">.*?</span></span>}m
  # Where the text of an entry ends and its end matter begins: ledger, positions, bibliography, notes.
  BACK = %r{</div>\s*(?:<p class="explicit"|<div class="after">)}
  HEADING = %r{<h([234]) id="([^"]+)"[^>]*>(.*?)</h\1>}m

  Page = Struct.new(:slug, :title, :url, :head, :parts, :tail)
  # The text from one heading to the next. The first part has no heading, so its id is nil.
  Part = Struct.new(:id, :title, :html, :level)

  module_function

  def pattern(term)
    words = term["match"] || ["#{Regexp.escape(term["term"])}s?"]
    /(?<![\p{L}\p{N}-])(?:#{words.join("|").gsub(/\\? /, '\s')})(?![\p{L}\p{N}-])/i
  end

  # A disputed question sets a Latin formula in front of its headings, which is left out of link text.
  def plain(html) = html.sub(%r{\A<span lang="la">[^<]*</span>(?=\S)}, "").gsub(/<[^>]+>/, "").strip

  # The entry's text, cut at its headings. The parts put together again are the same text.
  def read(slug, title, url, html)
    start = html.index('<div class="preamble">') or return
    stop = html.index(BACK, start) || html.index("</article>", start)
    parts = [Part.new(nil, nil, +"", 1)]
    at = start
    html[start...stop].scan(HEADING) do
      m = $~
      parts.last.html << html[at...(start + m.begin(0))]
      parts << Part.new(m[2], plain(m[3]), +"", m[1].to_i)
      at = start + m.begin(0)
    end
    parts.last.html << html[at...stop]
    Page.new(slug, title, url, html[0...start], parts, html[stop..])
  end

  def link(page, id, words) = %(<a href="#{page.url}##{id}">#{words}</a>)

  # The page and part that "slug#section" names, or nil.
  def find(pages, target)
    slug, id = target.split("#", 2)
    page = pages[slug] or return
    part = page.parts.find { |p| p.id == id } or return
    [page, part]
  end

  # What is wrong with the two data files. "sections" maps each slug to its section ids.
  def problems(terms, connections, sections)
    found = []
    check = lambda do |target, name|
      slug, id = target.to_s.split("#", 2)
      if id.to_s.empty? then found << "#{name}: #{target.inspect} should be written slug#section"
      elsif sections[slug] && !sections[slug].include?(id) then found << "#{name}: the entry #{slug} has no section ##{id}" end
    end
    terms.each do |t|
      name = "term #{t["term"].inspect}"
      found << "#{name}: needs a term and a gloss" if t["term"].to_s.empty? || t["gloss"].to_s.empty?
      [t["home"], *t["also"]].each { |target| check.(target, name) }
      begin
        pattern(t)
      rescue RegexpError => e
        found << "#{name}: #{e.message}"
      end
    end
    terms.map { |t| t["term"].to_s.downcase }.tally.each { |t, n| found << "term #{t.inspect} is listed #{n} times" if n > 1 }
    connections.each do |c|
      pair = Array(c["between"])
      name = "connection #{pair.join(" and ")}"
      found << "#{name}: needs two sections and a reason" if pair.size != 2 || c["why"].to_s.empty?
      found << "#{name}: both sections are in one entry" if pair.map { |t| t.to_s.split("#").first }.uniq.size == 1
      pair.each { |target| check.(target, name) }
    end
    connections.map { |c| Array(c["between"]).sort }.tally.each { |pair, n| found << "connection #{pair.join(" and ")} is listed #{n} times" if n > 1 }
    found
  end

  def link_terms(page, terms, pages, see, text)
    whole = page.parts.map(&:html).join
    here = terms.filter_map do |t|
      target = find(pages, t["home"])
      next if target.nil? || target[0] == page || Array(t["not_in"]).include?(page.slug)
      re = pattern(t)
      { term: t, re: re, page: target[0], id: target[1].id } if re.match?(whole)
    end
    open = here.dup
    count = 0
    page.parts.each do |part|
      open = here.dup if part.level == 2
      # A section already joined to the term's home does not need the term linked as well.
      ready = open.reject do |t|
        part.html.include?(%("#{t[:page].url}##{t[:id]}")) || part.html.include?(%("#{t[:page].url}")) ||
          see[[page.slug, part.id]].any? { |(p, s), _| p == t[:page] && s.id == t[:id] }
      end
      ready = ready.select { |t| t[:re].match?(part.html) }
      next if ready.empty?
      held = []
      body = part.html.gsub(CLOSED) { held << $&; "\u0000#{held.size - 1}\u0000" }
      quote = 0
      body = body.gsub(/<[^>]*>|\u0000\d+\u0000|[^<\u0000]+/) do |piece|
        if piece.start_with?("<", "\u0000")
          quote = 0 if piece =~ /\A<\/?(?:p|li|div)\b/
          next piece
        end
        out = +""
        rest = piece
        until ready.empty?
          hit = ready.filter_map { |t| (m = t[:re].match(rest)) && [m.begin(0), -m[0].size, m, t] }.min_by { |h| h[0, 2] } or break
          _, _, m, t = hit
          before = m.pre_match
          quote += before.count("“") - before.count("”")
          out << before
          rest = m.post_match
          if quote.positive?
            quote += m[0].count("“") - m[0].count("”")
            out << m[0]
          else
            ready.delete(t)
            open.delete(t)
            (t[:term]["used"] ||= []) << [page, part.id]
            note = "term-#{count += 1}"
            out << %(<span class="gloss term"><a href="#{t[:page].url}##{t[:id]}" aria-describedby="#{note}">#{m[0]}</a><span role="tooltip" id="#{note}">#{text.(t[:term]["gloss"])}</span></span>)
          end
        end
        quote += rest.count("“") - rest.count("”")
        out << rest
      end
      part.html = body.gsub(/\u0000(\d+)\u0000/) { held[$1.to_i] }
    end
  end

  # { [slug, id] => [[page, part], ...] }: the places in other entries whose text links to a section.
  def incoming(pages)
    found = Hash.new { |h, k| h[k] = [] }
    urls = pages.values.to_h { |p| [p.url, p] }
    pages.each_value do |page|
      page.parts.each do |part|
        part.html.scan(/<a href="([^"#]+)(?:#([^"]+))?"/).uniq.each do |url, id|
          target = urls[url]
          found[[target.slug, id]] << [page, part] if target && target != page
        end
      end
    end
    found
  end

  # { [slug, id] => [[[page, part], why], ...] }: each pair of connections.yml, from both ends.
  def pairs(pages, connections)
    see = Hash.new { |h, k| h[k] = [] }
    connections.each do |c|
      a, b = c["between"].map { |target| find(pages, target) }
      next unless a && b
      [[a, b], [b, a]].each { |(page, part), other| see[[page.slug, part.id]] << [other, c["why"]] }
    end
    see
  end

  def add_ties(pages, see, from, text)
    pages.each_value do |page|
      page.parts.each do |part|
        next unless part.id
        key = [page.slug, part.id]
        lines = see[key].map { |(p, s), why| %(<p><b>See also</b> #{link(p, s.id, s.title)} in #{p.title}. #{text.(why)}</p>) }
        # Someone who can already see a place under "See also" need not be told of it twice.
        others = from[key].select { |p, s| s.id && see[key].none? { |other, _| other == [p, s] } }
        if others.any?
          list = others.group_by(&:first).map { |p, places| "<li>#{p.title}: #{places.map { |_, s| link(p, s.id, s.title) }.join("; ")}</li>" }.join
          count = others.size == 1 ? "one section of another entry" : "#{others.size} sections of other entries"
          lines << "<details><summary>Linked from #{count}</summary><ul>#{list}</ul></details>"
        end
        next if lines.empty?
        block = %(<aside class="ties" aria-label="Connected sections">#{lines.join}</aside>\n)
        # The last section is followed by the end of the text's own element.
        part.html = part == page.parts.last ? part.html.sub(%r{(?:</div>\s*)?\z}) { block + $& } : part.html + block
      end
    end
  end

  # Entries that link here and that the entry's own list of related entries leaves out.
  def add_related(page, pages, from)
    listed = page.tail[%r{<h2 id="related-entries">.*?</section>}m] or return
    sources = from.select { |(slug, _), _| slug == page.slug }.values.flatten(1).map(&:first).uniq(&:slug)
    new = sources.reject { |p| listed.include?(%("#{p.url}")) }
    return if new.empty?
    links = new.sort_by(&:title).map { |p| %(<a href="#{p.url}">#{p.title}</a>) }.join(" | ")
    page.tail = page.tail.sub(listed) { listed.sub("</section>") { "<p>Also linked from: #{links}</p></section>" } }
  end

  def terms_list(terms, pages, text)
    place = ->(page, part) { "#{part ? link(page, part.id, part.title) + " in " : ""}#{page.title}" }
    rows = terms.sort_by { |t| t["term"].unicode_normalize(:nfd).gsub(/\p{Mn}/, "").downcase }.filter_map do |t|
      home = find(pages, t["home"]) or next
      also = Array(t["also"]).filter_map { |target| find(pages, target) }
      used = (t["used"] || []).uniq(&:first).map { |page, id| %(<a href="#{page.url}#{"##{id}" if id}">#{page.title}</a>) }
      id = t["term"].unicode_normalize(:nfd).gsub(/\p{Mn}/, "").downcase.gsub(/[^a-z0-9]+/, "-").gsub(/\A-|-\z/, "")
      %(<dt id="#{id}">#{text.(t["term"])}</dt><dd><p>#{text.(t["gloss"])}</p><p class="more">Treated in #{place.(*home)}) +
        "#{"; also #{also.map { |a| place.(*a) }.join("; ")}" if also.any?}.#{" Used in: #{used.join(" | ")}" if used.any?}</p></dd>"
    end
    %(<dl class="terms">#{rows.join("\n")}</dl>)
  end

  def run(site)
    terms = (site.data["terms"] || []).map(&:dup)
    connections = (site.data["connections"] || {})["connections"] || []
    converter = site.find_converter_instance(Jekyll::Converters::Markdown)
    text = ->(words) { converter.convert(words).strip.sub(/\A<p>/, "").sub(%r{</p>\z}, "") }
    base = site.config["baseurl"].to_s.chomp("/")

    docs = site.collections["entries"].docs.reject { |d| d.data["status"] == "placeholder" }
    docs = docs.sort_by { |d| d.data["title"] }
    pages = docs.to_h { |d| [d.data["slug"], read(d.data["slug"], text.(d.data["title"]), base + d.url, d.output)] }.compact
    problems(terms, connections, pages.transform_values { |p| p.parts.filter_map(&:id) }).each { |p| Jekyll.logger.warn "Links:", p }

    # The writers' own links are read before any link is added, and terms are linked before the
    # "See also" lines go in, so that neither step picks up what this file has written.
    from = incoming(pages)
    see = pairs(pages, connections)
    pages.each_value { |page| link_terms(page, terms, pages, see, text) }
    add_ties(pages, see, from, text)
    pages.each_value { |page| add_related(page, pages, from) }
    docs.each do |d|
      page = pages[d.data["slug"]] or next
      d.output = page.head + page.parts.map(&:html).join + page.tail
      # The script that keeps a rollover note inside the window comes with gloss.rb.
      d.output = d.output.sub("</body>") { Gloss::SCRIPT + "</body>" } if d.output.include?('class="gloss term"') && !d.output.include?(Gloss::SCRIPT)
    end
    list = site.pages.find { |p| p.url == "/terms/" }
    list.output = list.output.sub("<!-- terms -->") { terms_list(terms, pages, text) } if list
    Jekyll.logger.info "Links:", "#{terms.sum { |t| (t["used"] || []).size }} uses of #{terms.size} terms, #{connections.size} pairs of sections"
  end
end

Jekyll::Hooks.register(:site, :post_render) { |site| Crosslinks.run(site) } if defined?(Jekyll)
