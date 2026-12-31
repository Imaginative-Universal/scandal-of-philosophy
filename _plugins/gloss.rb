# Puts a rollover note on references that a general reader may not know how to read.
# It works on the finished page, so an entry only needs the reference itself.
# Each kind of reference has a pattern and a method that writes the note for one match.
module Gloss
  ROMAN = /(?:x[ivxl]*|i[xv]|v?i{1,3}|v)/ # never "ll", as in "All"
  TO = /(?:[–-]| to )/
  KANT_PAGES = /(?:\d{1,3}(?:#{TO}\d{1,3})?|#{ROMAN}(?:#{TO}#{ROMAN})?)/
  # A page number alone needs two digits, because A1 and B2 are also labels of arguments. B1 is
  # Kant's page only in parentheses. "68 B125" is a fragment of Democritus,
  # and "Canon B71" is by the Later Mohists.
  KANT = %r{(?<![\w.§/–-])(?<!68[ ])(?<!Canon[ ])(?<!Canons[ ])(?<!Canons[ ][AB]\d\d[ ]and[ ])(?:
      A(?<a>#{KANT_PAGES})/B(?<b>#{KANT_PAGES}) |
      (?<edition>[AB])(?<pages>\d{2,3}(?:#{TO}\d{1,3})?|[ ]?#{ROMAN}(?:#{TO}#{ROMAN})?) |
      (?<=\()B(?<first>1)(?=[);])
    )(?![\w])(?<note>,?[ ](?:note\b|n\.))?}x
  # Bekker's numbers always have a line. Without one, 1996a is a year.
  ARISTOTLE = /(?<![\w.§–-])(?<page>\d{3,4})(?<col>[ab])(?<line>\d{1,2})(?:[–-](?:(?<page2>\d{3,4})?(?<col2>[ab]))?(?<line2>\d{1,2}))?(?!\w)/
  PLATO = /(?<![\w.§–:-])(?<page>\d{2,3})(?<part>[a-e])(?:[–-](?<page2>\d{2,3})?(?<part2>[a-e]))?(?!\w)/

  # The Chinese Buddhist canon: "T 52: 31b" has the shape of a page of Plato after its volume number,
  # and so has a second page in the same reference ("T 52: 28a–b and 31b–32a").
  TAISHO = /T (?<volume>\d{1,2}): (?:\d[\da-c–]*(?:,| and) )?\z/

  SKIP = %r{<(script|style|a|button|table|h[1-6]|title)\b.*?</\1>|<section class="back (?:bibliography|other-internet-resources)">.*?</section>}m
  EDITIONS = { 'A' => ['first', 1781], 'B' => ['second', 1787] }.freeze
  COLUMNS = { 'a' => 'left', 'b' => 'right' }.freeze
  MARGIN = 'Most translations print these numbers in the margin, so the reference works in any of them.'

  # "131–2" is pages 131 to 132.
  def self.pages(text)
    from, to = text.strip.split(TO)
    return "page #{from}" unless to
    to = from[0, from.size - to.size] + to if to =~ /\d/ && to.size < from.size
    "pages #{from} to #{to}"
  end

  def self.kant(ref)
    if ref[0] =~ /\AB ?xxxix(,? note| n\.)\z/
      return 'A page in Kant’s <em>Critique of Pure Reason</em>. “B” is the second edition, of 1787 (“A” is the first, of 1781). ' \
        '“xxxix” is page 39 of its preface, and the note is Kant’s footnote there, where he calls it a scandal of philosophy that ' \
        'the existence of things outside us must be accepted on faith. Most translations print these page numbers in the margin.'
    end
    places = ref[:a] ? [['A', ref[:a]], ['B', ref[:b]]] : [[ref[:edition] || 'B', ref[:pages] || ref[:first]]]
    where = places.map do |edition, number|
      name, year = EDITIONS[edition]
      "#{pages(number)} of #{'the preface to ' if number =~ /[ivxl]/}the #{name} edition (#{edition}, #{year})"
    end.join(' and ')
    where = "a footnote on #{where}" if ref[:note]
    "Kant’s <em>Critique of Pure Reason</em>, #{where}. #{MARGIN}"
  end

  def self.aristotle(ref)
    column = ->(letter) { "#{COLUMNS[letter]} column (#{letter})" }
    start = "page #{ref[:page]}, #{column[ref[:col]]}, "
    where = if ref[:col2]
      start + "line #{ref[:line]}, to #{"page #{ref[:page2]}, " if ref[:page2]}#{column[ref[:col2]]}, line #{ref[:line2]}"
    else
      start + (ref[:line2] ? "lines #{ref[:line]} to #{ref[:line2]}" : "line #{ref[:line]}")
    end
    "Aristotle, #{where}, in Immanuel Bekker’s Greek edition of 1831. #{MARGIN}"
  end

  def self.plato(ref)
    where = if ref[:part2] && !ref[:page2]
      "page #{ref[:page]}, sections #{ref[:part]} to #{ref[:part2]}"
    else
      "page #{ref[:page]}, section #{ref[:part]}#{", to page #{ref[:page2]}, section #{ref[:part2]}" if ref[:page2]}"
    end
    "Plato, #{where}, in the edition printed by Henri Estienne (Stephanus) in 1578. #{MARGIN}"
  end

  def self.taisho(ref)
    part = ->(page, letter) { "page #{page}, part #{letter}" }
    from = part[ref[:page], ref[:part]]
    where = ref[:part2] ? "#{from}, to #{ref[:page2] ? part[ref[:page2], ref[:part2]] : "part #{ref[:part2]}"}" : from
    "Volume #{ref.pre_match[TAISHO, :volume]}, #{where}, of the Taishō edition of the Chinese Buddhist canon " \
      '(Tokyo, 1924 to 1934). Each page is printed in three parts, a, b, and c.'
  end

  KINDS = { kant: KANT, aristotle: ARISTOTLE, plato: PLATO }.freeze

  SCRIPT = <<~HTML.freeze
    <script>
    // Keeps an open note inside the window, and closes it with Escape.
    for (const box of document.querySelectorAll('.gloss')) {
      const note = box.lastElementChild;
      const open = () => {
        box.classList.remove('shut', 'up'); note.style.left = '';
        const r = note.getBoundingClientRect(), wide = document.documentElement.clientWidth;
        note.style.left = Math.max(16 - r.left, Math.min(0, wide - 16 - r.right)) + 'px';
        box.classList.toggle('up', r.bottom > innerHeight && box.getBoundingClientRect().top > r.height);
      };
      box.addEventListener('pointerenter', open);
      box.addEventListener('focusin', open);
    }
    addEventListener('keydown', (e) => { if (e.key === 'Escape') document.querySelectorAll('.gloss').forEach((box) => box.classList.add('shut')); });
    </script>
  HTML

  # Every reference opens its note on hover or tap. Only the first of each kind in a section is a
  # stop for the Tab key, since a long entry has more than a hundred of them.
  def self.add(html)
    head, main, rest = html.partition(/<main\b/)
    count = 0
    held = []
    body = rest.gsub(SKIP) { held << $&; "\u0000#{held.size - 1}\u0000" }
    seen = {}
    # "408b" alone is Aristotle's where the same page also cites 408b18.
    bekker = body.scan(/(?<![\w.])\d{3,4}[ab](?=\d)/).uniq
    # "B71" alone is a Mohist canon where the same page also cites "Canon B71" or "Canons A74, B35, and B71".
    canons = body.scan(/\bCanons?((?:(?:,| and|, and)? [AB]\d\d\b)+)/).flat_map { |list| list[0].scan(/[AB]\d\d/) }.uniq
    body = body.gsub(/<[^>]*>|\u0000\d+\u0000|[^<\u0000]+/) do |piece|
      seen = {} if piece.start_with?("\u0000") && held[piece[1..].to_i].start_with?('<h2')
      next piece if piece.start_with?('<', "\u0000")
      KINDS.each_with_object([]) do |(kind, pattern), found|
        piece.scan(pattern) { found << [$~.begin(0), $~.end(0), kind, $~] }
      end.each { |f| f[2] = :taisho if f[2] == :plato && f[3].pre_match =~ TAISHO }
        .reject { |f| f[2] == :plato && bekker.include?(f[3][0]) }
        .reject { |f| f[2] == :kant && canons.include?(f[3][0]) }.sort_by(&:first).reverse.tap do |found|
        firsts = found.reverse.uniq { |f| f[2] }.reject { |f| seen[f[2]] }
        firsts.each { |f| seen[f[2]] = true }
        found.each do |f|
          from, to, kind, ref = f
          count += 1
          piece = piece[0...from] +
            %(<span class="gloss"><span role="button" tabindex="#{firsts.include?(f) ? 0 : -1}" aria-describedby="gloss-#{count}">#{ref[0]}</span>) +
            %(<span role="tooltip" id="gloss-#{count}">#{send(kind, ref)}</span></span>) + piece[to..]
        end
      end
      piece
    end
    body = body.gsub(/\u0000(\d+)\u0000/) { held[$1.to_i] }
    return html if count.zero?
    (head + main + body).sub('</body>') { SCRIPT + '</body>' }
  end
end

Jekyll::Hooks.register([:pages, :documents], :post_render) do |page|
  page.output = Gloss.add(page.output) if page.output_ext == '.html'
end
