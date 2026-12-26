# Puts a rollover note on references that a general reader may not know how to read.
# It works on the finished page, so an entry only needs the reference itself.
module Gloss
  NOTES = [
    [/\bB ?xxxix(?:,? note\b| n\.)/,
     'A page in Kant’s <em>Critique of Pure Reason</em>. “B” is the second edition, of 1787 (“A” is the first, of 1781). ' \
     '“xxxix” is page 39 of its preface, and the note is Kant’s footnote there, where he calls it a scandal of philosophy that the existence of things outside us must be accepted on faith. ' \
     'Most translations print these page numbers in the margin.']
  ].freeze
  SKIP = /<(script|style|a|button|h[1-6]|title)\b.*?<\/\1>/m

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

  def self.add(html)
    head, main, rest = html.partition(/<main\b/)
    count = 0
    held = []
    body = rest.gsub(SKIP) { held << $&; "\u0000#{held.size - 1}\u0000" }
    body = body.gsub(/(<[^>]*>)|([^<]+)/) do
      next $1 if $1
      NOTES.reduce($2) do |text, (pattern, note)|
        text.gsub(pattern) do |ref|
          count += 1
          %(<span class="gloss"><span role="button" tabindex="0" aria-describedby="gloss-#{count}">#{ref}</span><span role="tooltip" id="gloss-#{count}">#{note}</span></span>)
        end
      end
    end
    body = body.gsub(/\u0000(\d+)\u0000/) { held[$1.to_i] }
    return html if count.zero?
    (head + main + body).sub('</body>') { SCRIPT + '</body>' }
  end
end

Jekyll::Hooks.register([:pages, :documents], :post_render) do |page|
  page.output = Gloss.add(page.output) if page.output_ext == '.html'
end
