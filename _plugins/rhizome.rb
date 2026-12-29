# Gathers what the map at /map/ draws, from the entries themselves: positions, claims,
# premises, objections, open problems, topics and their dated questions, and the sentences that name two philosophers together.
# Jekyll runs this on every build, so a new or revised entry reaches the map without extra work.
#
# To see the data and its warnings without building the site:
#   ruby _plugins/rhizome.rb > /tmp/rhizome.json
#
# Short labels for claims, questions, and entries are in _data/rhizome.yml. The README explains them.
require "json"
require "yaml"
require "date"
require "digest"

module Rhizome
  ABBREVIATIONS = /\b(?:[A-Z]|ch|chs|pp?|vol|vols|sec|secs|cf|ed|eds|trans|no|nos|fig|e\.g|i\.e|etc|al|St|Dr|Mr|Ms|v|vs|ca?)\.\z/
  RELATION = /\b(?:reject|repl(?:y|ies|ied)|answer|object|argue|den(?:y|ies|ied)|against|agree|criti|respon|follow|develop|accept|concede|read|share|oppos|correct|borrow|against)/i
  CLAIM_ID = /\b[a-z][a-z-]*-c\d+\b/
  # Openings that lean on the sentence before, so that the sentence reads badly by itself.
  LEANING = /\A(?:The (?:second|first|third|other|same|latter|former)|This|That|These|Those|It|He|She|They|His|Her|Their|Here|Where|Such|So|But|And|Then|Both|Neither|Either|If so)\b/
  CENTURIES = %w[first second third fourth fifth sixth seventh eighth ninth tenth eleventh twelfth thirteenth fourteenth fifteenth sixteenth seventeenth eighteenth nineteenth twentieth]
  # YAML reads a bare yes or no as true or false, and older entries may have written either.
  PERSISTED = { "lasting" => "lasting", "yes" => "lasting", "true" => "lasting", "lapsed" => "lapsed", "no" => "lapsed", "false" => "lapsed", "disputed" => "disputed", "unknown" => "unknown" }
  PER_PAIR = 4      # sentences kept for each pair of philosophers
  PER_ENTRY = 2     # sentences kept for each philosopher in each entry
  PER_LINK = 2      # sentences kept for each entry that links to another
  EXTRA_MENTIONS = 8 # sentences that must name an author who holds no listed position

  module_function

  def digest(text) = Digest::SHA256.hexdigest(text)[0, 6]

  def plain(text)
    text.gsub(/\[\^[^\]]+\]/, "")
        .gsub(/!\[[^\]]*\]\([^)]*\)/, "")
        .gsub(/\[((?:[^\[\]]|\[[^\]]*\])*)\]\((?:[^()]|\([^)]*\))*\)(?:\{[^}]*\})?/, '\1')
        .gsub(/\{[:#][^}]*\}/, "").gsub(/<[^>]+>/, "").gsub(/\*\*/, "").gsub(/\\([*_\[\]()])/, '\1')
        .gsub(/\s+/, " ").strip
  end

  def sentences(paragraph)
    out = []
    paragraph.split(/(?<=[.?!]|[.?!]["”’)]|\.\*)\s+(?=["“‘(*\[]?[A-ZÀ-Þ])/).each do |part|
      if out.any? && (out.last =~ ABBREVIATIONS || out.last.count("(") > out.last.count(")")) then out[-1] += " #{part}"
      else out << part end
    end
    out
  end

  def slugify(text) = text.unicode_normalize(:nfd).gsub(/\p{Mn}/, "").downcase.gsub(/[^a-z0-9]+/, "-").gsub(/\A-|-\z/, "")

  # [[surname, given name, whole line], ...], one for each author of each item
  def bibliography(text)
    last = nil
    text.scan(/^- (.+)$/).flatten.flat_map do |line|
      line = line.sub(/\A[–—-]{2,3}/, last) if last && line =~ /\A[–—-]{2,3}/
      names = line[/\A(.+?),?\s+(?:\(eds?\.\),?\s*)?(?:c\. )?\[?\d{4}/, 1]
      next [] unless names
      last = names
      first, rest = names.match(/\A([^,]+), ([^,]+?)(?:,? and |, |\z)(.*)/)&.captures&.then { |s, g, r| [[s, g], r] }
      next [] unless first
      others = rest.split(/,? and |, /).filter_map { |n| n =~ /\A((?:[A-Z][^ ]*\.? )+)((?:van |von |de |Van )*\S+)\z/ ? [$2, $1.strip] : nil }
      [first, *others].reject { |s, g| g =~ /\*|"/ }.map { |s, g| [s, g.sub(/ \(ed.*/, ""), line] }
    end
  end

  def normal(text) = text.downcase.gsub(/[^[:alnum:]]+/, " ").strip

  # The first surname of an author line such as "Huh et al." or "Bender and Koller", and
  # whether the line names one person, exactly two, or a larger group.
  def author_key(author)
    return [author[/\A[^,]+?(?=,| et al| and )/], :group] if author =~ / et al| and (?:others|colleagues)|,.* and /
    author.include?(" and ") ? [author, :pair] : [author, :one]
  end

  def build(source, entries)
    labels = File.exist?("#{source}/_data/rhizome.yml") ? YAML.safe_load(File.read("#{source}/_data/rhizome.yml", encoding: "UTF-8")) : {}
    gists = labels["claims"] || {}
    same = labels["same_person"] || {}
    briefs = labels["questions"] || {}
    file = "#{source}/_data/topics.yml"
    topics = (File.exist?(file) ? YAML.safe_load(File.read(file, encoding: "UTF-8")) : []) + [{ "slug" => "other", "name" => "Outside the fifteen topics" }]
    name_of = ->(pos) { same[pos["author"]] || pos["author"] }
    warnings = []

    docs = entries.map do |front, body|
      main, bib = body.split(/^## Bibliography.*$/, 2)
      { front: front, slug: front["slug"], main: main, bib: bibliography(bib.to_s) }
    end

    # Philosophers: everyone with a listed position, then authors the prose names often.
    people = {}
    docs.each do |d|
      (d[:front]["positions"] || []).each do |pos|
        key, kind = author_key(name_of.(pos))
        person = people[slugify(key)] ||= { id: slugify(key), name: kind == :group ? "#{key} et al." : key, key: key, kind: kind, given: [] }
        next unless kind == :one
        found = d[:bib].find { |s, _, line| s.split.last == key.split.last && normal(line).include?(normal(pos["work"])) } ||
                d[:bib].find { |s, _, _| s == key }
        person[:given] << found[1] if found && found[1] !~ /\d/
      end
    end
    counts = Hash.new(0)
    docs.each do |d|
      text = plain(d[:main])
      alone = d[:bib].group_by(&:last).values.select(&:one?).map { |((s, g, _))| [s, g] }.uniq(&:first)
      alone.each { |s, g| counts[[s, g[0]]] += text.scan(/\b#{Regexp.escape(s)}\b/).size unless s.size < 3 || people[slugify(s)] }
    end
    counts.group_by { |(s, _), _| s }.each do |surname, list|
      (_, initial), n = list.max_by(&:last)
      next if n < EXTRA_MENTIONS || people.values.any? { |p| p[:kind] != :one && p[:key] =~ /\b#{Regexp.escape(surname)}\b/ }
      people[slugify(surname)] = { id: slugify(surname), name: surname, key: surname, kind: :one, extra: true,
                                   given: docs.flat_map { |d| d[:bib] }.select { |s, g, _| s == surname && g[0] == initial }.map { |b| b[1] } }
    end
    people.each_value do |p|
      p[:initial] = p[:given].map { |g| g[0] }.tally.max_by(&:last)&.first
      given = (p[:given] + docs.flat_map { |d| d[:bib].select { |s, g, _| p[:kind] == :one && s == p[:key] && g[0] == p[:initial] }.map { |b| b[1] } }).max_by { |g| g.scan(/[[:lower:]]/).size }
      p[:full] = given && given.split.first != p[:key].split.first ? "#{given} #{p[:key]}" : p[:name]
    end

    # Who a text names. Two people with one surname in an entry's bibliography are told apart
    # only by the initial, so an ambiguous surname is left out.
    finder = docs.to_h do |d|
      initials = d[:bib].group_by(&:first).transform_values { |v| v.map { |b| b[1][0] }.uniq }
      usable = people.values.select { |p| p[:kind] != :one || p[:initial].nil? || (initials[p[:key]] || [p[:initial]]) == [p[:initial]] }
      patterns = usable.sort_by { |p| [p[:kind] == :pair ? 0 : 1, -p[:key].size] }.map do |p|
        [p[:id], p[:kind] == :group ? /\b#{Regexp.escape(p[:key])}\b(?=,| et al| and )/ : /(?<![\p{L}-])#{Regexp.escape(p[:key])}(?![\p{L}-])/]
      end
      [d[:slug], lambda { |text|
        text = text.dup
        patterns.filter_map { |id, re| id if text.gsub!(re, " ") }
      }]
    end

    stances, claims, problems, questions, passages = [], [], [], [], []
    slugs = docs.map { |d| d[:slug] }
    link_counts = Hash.new(0)
    sections = {}

    docs.each do |d|
      slug, front, names = d[:slug], d[:front], finder[d[:slug]]
      heads = sections[slug] = {}
      section = nil
      in_note = false
      d[:main].split(/\n\s*\n/).each do |block|
        if block =~ /\A\s*#+ +(.+?)\s*\{#([^}]+)\}/
          section = $2
          heads[section] = plain($1)
          block = block.lines.drop(1).join
        end
        next if block =~ /\A\s*(?:\||<|\[\^|#|\s*\{%)/
        linked = block.scan(/\]\(([a-z-]+)(?:#[\w-]+)?\)/).flatten.uniq & slugs - [slug]
        sentences(block.gsub(/\s+/, " ").sub(/\A[>\-*\d.]+ /, "")).each do |raw|
          to = raw.scan(/\]\(([a-z-]+)(?:#[\w-]+)?\)/).flatten.uniq & linked
          to.each { |t| link_counts[[slug, t]] += 1 }
          text = plain(raw)
          next if text.size < 60 || text.size > 420 || text.count("(") != text.count(")") || text.count('"').odd?
          who = names.(text)
          passages << { e: slug, s: section, t: text, p: who, to: to } if who.any? || to.any?
        end
      end

      # A reply such as "Rejects Moore" can only mean someone, so an ambiguous surname there
      # is taken to be the philosopher who holds a position in the same entry.
      here = (front["positions"] || []).map { |pos| slugify(author_key(name_of.(pos))[0]) }
      replied = ->(text) { (names.(text) + here.select { |id| text =~ /\b#{Regexp.escape(people[id][:key])}\b/ }).uniq }
      (front["positions"] || []).each do |pos|
        id = slugify(author_key(name_of.(pos))[0])
        reply = pos["reply"].to_s
        stances << { p: id, e: slug, w: pos["work"].to_s, y: pos["year"], t: pos["stance"], r: reply, a: replied.(reply) - [id], s: pos["section"], m: names.(pos["stance"]) - [id] }
      end
      (front["claims"] || []).each do |c|
        gist = gists[c["id"]]
        gist = nil.tap { warnings << "#{c['id']}: no short label" } unless gist
        if gist && gist["for"] != digest(c["claim"])
          warnings << "#{c['id']}: the claim was reworded, so its short label \"#{gist['label']}\" is not used; check it and set for: #{digest(c['claim'])}"
          gist = nil
        end
        part = ->(text) { { t: text, p: names.(text), c: text.scan(CLAIM_ID).uniq - [c["id"]] } }
        claims << { id: c["id"], e: slug, t: c["claim"], g: gist && gist["label"], s: c["section"], l: c["level"], st: c["status"], x: c["withdrawn"] ? 1 : nil,
                    f: c["proof"], d: c["depends_on"] || [], a: Array(c["answers"]) - ["none"], p: names.(c["claim"]), pr: (c["premises"] || []).map(&part), ob: (c["objections"] || []).map(&part) }.compact
      end
      (front["problems"] || []).each do |q|
        problems << { id: q["id"], e: slug, t: q["question"], test: q["test"], k: q["kind"], st: q["status"], b: q["bears_on"] || [], p: names.(q["question"]) }
      end
    end

    # The questions the entries pose: dated versions of a topic, each with its conditions. The
    # fields were added on 2026-12-28, so an older entry may lack all but the question itself.
    docs.each do |d|
      slug, names = d[:slug], finder[d[:slug]]
      (d[:front]["questions"] || []).each do |q|
        id, dated = q["id"], q["dated"]
        brief = briefs[id]
        print = digest([q["question"], dated].compact.join("\n"))
        if brief.nil? || brief["for"] != print
          warnings << (brief ? "#{id}: the question or its date was reworded, so its short label \"#{brief['label']}\" is not used; check it and set for: #{print}" : "#{id}: no short label; for: #{print}")
          brief = nil
        end
        under = q["topic"] ? Array(q["topic"]) : topics.select { |t| (t["placed"] || []).include?(id) }.map { |t| t["slug"] }
        under &= topics.map { |t| t["slug"] }
        warnings << "#{id}: no known topic, so it is shown only inside its entry" if under.empty?
        ties = q["condition_links"] || []
        conditions = (q["conditions"] || []).each_with_index.filter_map do |text, i|
          next if text.start_with?("Withdrawn:")
          tied = ties.select { |l| Array(l["condition"]).include?(i + 1) }
          { n: i + 1, t: text, p: names.(text), c: tied.select { |l| l["relation"] == "same" }.flat_map { |l| l["ids"] }, no: tied.select { |l| l["relation"] == "denies" }.flat_map { |l| l["ids"] } }
        end
        year, words = first_date(dated)
        year, words = brief["year"], brief["when"] if brief && brief["year"]
        questions << { id: id, e: slug, t: q["question"], g: brief && brief["label"], tp: under, y: year, wh: words, dt: dated,
                       ps: PERSISTED[q["persisted"].to_s], o: q["outcome"], oc: q["outcome_claims"], on: q["worked_on"], cs: q["case"], sd: q["same_question_disputed"]&.to_s,
                       p: names.([q["question"], dated].compact.join(" ")), cn: conditions }.compact
      end
    end

    # Keep the most telling sentences for each pair, each philosopher in an entry, and each link.
    score = lambda { |x| (x[:t] =~ RELATION ? 0 : 60) + (x[:t].size - 170).abs / 3 + (x[:t] =~ LEANING ? 50 : 0) + [x[:p].size - 2, 0].max * 40 }
    ranked = passages.sort_by.with_index { |x, i| [score.(x), i] }
    pair_counts, kept_pair, kept_entry, kept_link = Hash.new(0), Hash.new(0), Hash.new(0), Hash.new(0)
    passages.each { |x| x[:p].combination(2) { |a| pair_counts[a.sort] += 1 } }
    kept = ranked.select do |x|
      wanted = false
      x[:p].combination(2) { |a| wanted ||= kept_pair[a.sort] < PER_PAIR } if x[:p].size < 5
      x[:p].each { |p| wanted ||= kept_entry[[x[:e], p]] < PER_ENTRY }
      x[:to].each { |t| wanted ||= kept_link[[x[:e], t]] < PER_LINK }
      next false unless wanted
      x[:p].combination(2) { |a| kept_pair[a.sort] += 1 }
      x[:p].each { |p| kept_entry[[x[:e], p]] += 1 }
      x[:to].each { |t| kept_link[[x[:e], t]] += 1 }
      true
    end
    mentions = Hash.new(0)
    passages.each { |x| x[:p].each { |p| mentions[p] += 1 } }

    # Pairs of sections that _data/connections.yml joins, for the line between their two entries.
    file = "#{source}/_data/connections.yml"
    pairs = File.exist?(file) ? YAML.safe_load(File.read(file, encoding: "UTF-8"))["connections"] || [] : []
    joins = pairs.filter_map do |c|
      ends = c["between"].map { |target| target.split("#", 2) }
      next unless ends.all? { |slug, id| sections.dig(slug, id) }
      ends.map(&:first).permutation(2) { |pair| link_counts[pair] += 1 }
      { a: ends[0], b: ends[1], t: c["why"] }
    end

    known = claims.map { |c| c[:id] }
    claims.each { |c| c[:d] &= known; (c[:pr] + c[:ob]).each { |x| x[:c] &= known } }
    problems.each { |q| q[:b] &= known }
    posed = questions.map { |q| q[:id] }
    claims.each { |c| c[:a] &= posed }
    questions.each { |q| q[:cn].each { |x| x[:c] &= known; x[:no] &= known } }

    data = {
      entries: docs.map { |d| { id: d[:slug], title: plain(d[:front]["title"]), label: (labels["entries"] || {})[d[:slug]] || plain(d[:front]["title"]), about: plain(d[:front]["summary"].to_s), kind: d[:front]["format"], sections: sections[d[:slug]] } },
      people: people.values.map { |p| { id: p[:id], name: p[:name], full: p[:full], n: mentions[p[:id]] } }.select { |p| p[:n] > 0 || stances.any? { |s| s[:p] == p[:id] } },
      stances: stances, claims: claims, problems: problems, questions: questions,
      topics: topics.map { |t| { id: t["slug"], name: t["name"] } }, passages: kept, joins: joins,
      pairs: pair_counts.map { |(a, b), n| [a, b, n] },
      links: link_counts.map { |(a, b), n| [a, b, n] }
    }
    [data, warnings]
  end

  def split_entry(text)
    _, front, body = text.split(/^---\s*$\n?/, 3)
    [YAML.safe_load(front, permitted_classes: [Date]), body]
  end

  # The first date in a question's `dated` line, as a year to sort by and as words to show:
  # "about 375 BCE" gives -375, "third century BCE" gives -300. _data/rhizome.yml can give better.
  def first_date(text)
    text.to_s[/(?:about )?\b\d{1,4} BCE|\w+ century(?: BCE)?|(?:about )?\b(?:1\d{3}|20\d\d)\b|about \d{3}\b/].then do |words|
      number = words&.[](/\d+/)&.to_i || (CENTURIES.index(words.split.first.downcase) if words)
      next [nil, nil] unless number
      number -= 1 if words =~ /\A\d+(?:st|nd|rd|th) century/ # the words in CENTURIES are counted from 0 already
      number = (number + (words.end_with?("BCE") ? 1 : 0)) * 100 if words.include?("century")
      [words.end_with?("BCE") ? -number : number, words]
    end
  end
end

if defined?(Jekyll)
  Jekyll::Hooks.register :site, :post_write do |site|
    entries = site.collections["entries"].docs.reject { |d| d.data["status"] == "placeholder" }.sort_by { |d| d.data["slug"] }
                  .map { |d| Rhizome.split_entry(File.read(d.path, encoding: "UTF-8")) }
    data, warnings = Rhizome.build(site.source, entries)
    warnings.each { |w| Jekyll.logger.warn "Map:", w }
    File.write(File.join(site.dest, "assets", "rhizome.json"), JSON.generate(data))
  end
  # Jekyll deletes files it did not write; this one is written by the hook above.
  Jekyll::Hooks.register(:site, :after_init) { |site| site.config["keep_files"] = (site.config["keep_files"] || []) | ["assets/rhizome.json"] }
elsif $PROGRAM_NAME == __FILE__
  root = File.expand_path("..", __dir__)
  entries = Dir["#{root}/_entries/*.md"].sort.map { |f| Rhizome.split_entry(File.read(f, encoding: "UTF-8")) }.reject { |f, _| f["status"] == "placeholder" }
  data, warnings = Rhizome.build(root, entries)
  warnings.each { |w| warn "Map: #{w}" }
  puts JSON.generate(data)
end
