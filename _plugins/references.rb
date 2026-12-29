# Links plain references on the finished pages, so writers need no markup:
# a section of a test, such as continental-tests-1#traces, on any page,
# a question or one of its conditions, such as consciousness-q1 or consciousness-q1.2, on any page, and
# the id of a claim or problem, such as external-world-c19, in a test.
module References
  SKIP = %r{<(script|style|a|title|h[1-6])\b.*?</\1>|<[^>]*>}m

  # targets maps the text of a reference to its address.
  def self.add(html, targets)
    return html if targets.empty?
    # A ledger prints an item's own id after a middle dot, and that one is not a reference.
    pattern = /(?<![\w-])(?<!· )(?:#{Regexp.union(targets.keys.sort_by { |k| -k.size })})(?![\w-])/
    head, main, rest = html.partition(/<main\b/)
    head + main + rest.gsub(/#{SKIP}|[^<]+/m) do |piece|
      piece.start_with?('<') ? piece : piece.gsub(pattern) { |ref| %(<a href="#{targets[ref]}">#{ref}</a>) }
    end
  end

  def self.of_tests(site)
    site.collections['tests'].docs.each_with_object({}) do |test, all|
      test.content.scan(/\{#([\w-]+)\}/) { |(id)| all["#{test.data['slug']}##{id}"] = "#{site.baseurl}#{test.url}##{id}" }
    end
  end

  def self.of_claims(site)
    site.collections['entries'].docs.each_with_object({}) do |entry, all|
      [*entry.data['claims'], *entry.data['problems']].each { |item| all[item['id']] = "#{site.baseurl}#{entry.url}##{item['id']}" }
    end
  end

  def self.of_questions(site)
    site.collections['entries'].docs.each_with_object({}) do |entry, all|
      [*entry.data['questions']].each do |q|
        ids = [q['id'], *(1..[*q['conditions']].size).map { |n| "#{q['id']}.#{n}" }]
        ids.each { |id| all[id] = "#{site.baseurl}#{entry.url}##{id}" }
      end
    end
  end
end

Jekyll::Hooks.register(:site, :pre_render) do |site|
  site.config['reference_targets'] = { tests: References.of_tests(site).merge(References.of_questions(site)), claims: References.of_claims(site) }
end

Jekyll::Hooks.register([:pages, :documents], :post_render) do |page|
  next unless page.output_ext == '.html'
  targets = page.site.config['reference_targets']
  in_test = page.respond_to?(:collection) && page.collection.label == 'tests'
  page.output = References.add(page.output, in_test ? targets[:tests].merge(targets[:claims]) : targets[:tests])
end
