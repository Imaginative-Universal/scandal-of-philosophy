# Links the places named in the `where` field of an entry's `traditions`: "section the-objection" becomes
# the section's title, and the id of a claim becomes a link. Conditions are linked by references.rb.
module Places
  NAMED = /\bsections? [a-z][a-z0-9-]*(?:(?:, and |, | and )[a-z][a-z0-9-]*)*/

  def self.headings(site)
    site.config['entry_headings'] ||= site.collections['entries'].docs.to_h do |entry|
      text = File.read(entry.path, encoding: 'UTF-8')
      [entry.data['slug'], text.scan(/^\#{2,4} (.+?) \{#([\w-]+)\}/).to_h { |title, id| [id, title.delete('*').tr("'", '’')] }]
    end
  end

  def link_places(text, slug)
    site = @context.registers[:site]
    titles = Places.headings(site)[slug] || {}
    claims = site.config.dig('reference_targets', :claims) || {}
    text = text.gsub(NAMED) do |all|
      all.gsub(/[a-z][a-z0-9-]*/) { |id| titles[id] ? %(<a href="##{id}">“#{titles[id]}”</a>) : id }
    end
    text.gsub(/(?<![\w#>-])[a-z][a-z-]*-[cp]\d+\b/) { |id| claims[id] ? %(<a href="#{claims[id]}">#{id}</a>) : id }
  end
end

Liquid::Template.register_filter(Places)
