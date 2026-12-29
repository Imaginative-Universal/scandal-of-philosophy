# Checks the front matter of every entry and test (required fields, allowed values, unique IDs) and the list of videos.
# Usage: ruby scripts/check_entries.rb
require "yaml"
require "date"

STATUS = %w[placeholder draft published]
CLAIM_STATUS = %w[claimed checked survived reviewed accepted]
QUESTION_OUTCOME = %w[open proved dissolved classified abandoned]
HELD = %w[accepted disputed rejected unknown]
TOPICS = YAML.safe_load(File.read("_data/topics.yml", encoding: "UTF-8"))
FAMILIES = YAML.safe_load(File.read("_data/traditions.yml", encoding: "UTF-8")).map { |x| x["slug"] }
DENIALS = YAML.safe_load(File.read("_data/denials.yml", encoding: "UTF-8"))
errors, warnings, refs, conditions, ids = [], [], [], [], Hash.new { |h, k| h[k] = [] }

Dir.glob("_entries/*.md").sort.each do |file|
  slug = File.basename(file, ".md")
  data = YAML.safe_load(File.read(file, encoding: "UTF-8")[/\A---\n(.*?)\n---\s*\n/m, 1] || "", permitted_classes: [Date]) || {}
  bad = ->(what) { errors << "#{file}: #{what}" }
  need = ->(item, name, fields) { fields.each { |f| bad.("#{name} has no #{f}") if item[f].nil? || item[f] == "" } }
  one_of = ->(value, list, name) { bad.("#{name} is #{value.inspect}, not one of #{list.join(", ")}") unless list.include?(value) }

  need.(data, "the entry", %w[title slug summary status])
  bad.("slug is #{data["slug"].inspect}, not #{slug}") unless data["slug"] == slug
  one_of.(data["status"], STATUS, "status")
  (data["positions"] || []).each { |p| need.(p, "position #{p["work"]}", %w[author work year stance]) }
  (data["positions"] || []).each { |p| bad.("position #{p["work"]} has the year #{p["year"].inspect}, not a number") unless p["year"].nil? || p["year"].is_a?(Integer) }

  (data["claims"] || []).each do |c|
    name = "claim #{c["id"]}"
    need.(c, name, %w[id claim level status premises section])
    bad.("#{name} does not follow the pattern #{slug}-c1") unless c["id"].to_s =~ /\A#{slug}-c\d+\z/
    one_of.(c["level"], (0..7).to_a, "#{name} level")
    one_of.(c["status"], CLAIM_STATUS, "#{name} status")
    one_of.(c["logic"], %w[informal classical intuitionistic], "#{name} logic") if c["logic"]
    %w[premises objections depends_on].each { |f| bad.("#{name} #{f} is not a list") unless c[f].nil? || c[f].is_a?(Array) }
    bad.("#{name} proof #{c["proof"]} is not in the repository") if c["proof"] && !File.file?(c["proof"])
    bad.("#{name} has gave_up and no denied_by") if c["gave_up"] && c["denied_by"].to_s.strip.empty?
    %w[gave_up denied_by].each { |f| bad.("#{name} #{f} is not a text") unless c[f].nil? || c[f].is_a?(String) }
    bad.("#{name} denied_by is #{c["denied_by"].inspect}; write nobody") if c["denied_by"].is_a?(String) && c["denied_by"] =~ /\A(nobody|no one|none)\b.?\z/i && c["denied_by"] != "nobody"
    listed = DENIALS.values.flatten.count(c["id"])
    bad.("#{name} is listed #{listed} times in _data/denials.yml") if listed > 1
    bad.("#{name} has \"(not yet matched\" in denied_by, so list it in _data/denials.yml") if listed.zero? && c["denied_by"].to_s.include?("(not yet matched")
    refs.concat((Array(c["answers"]) - ["none"]).map { |id| [file, name, id] })
    refs.concat(Array(c["replaces"]).map { |id| [file, name, id] })
    ids[c["id"]] << file
  end

  traditions = data["traditions"]
  if traditions && !(traditions.is_a?(Array) && traditions.all?(Hash))
    bad.("traditions is not a list of items")
  elsif traditions
    text = File.read(file, encoding: "UTF-8")
    traditions.each do |t|
      name = "tradition #{t["name"].inspect}"
      need.(t, name, %w[name family standing])
      one_of.(t["standing"], %w[included left_out not_examined], "#{name} standing")
      need.(t, name, { "included" => %w[question meets where], "left_out" => %w[question read reason], "not_examined" => %w[reason] }[t["standing"]] || [])
      Array(t["family"]).each { |f| one_of.(f, FAMILIES + ["other"], "#{name} family") }
      bad.("#{name} meets is not a list") unless t["meets"].nil? || t["meets"].is_a?(Array)
      Array(t["meets"]).each { |m| one_of.(m, %w[answer condition argument], "#{name} meets") }
      %w[name where read reason].each { |f| bad.("#{name} #{f} is not a text") unless t[f].nil? || t[f].is_a?(String) }
      bad.("#{name} is not_examined, so it can't name works that were read") if t["standing"] == "not_examined" && t["read"]
      refs.concat(Array(t["question"]).map { |id| [file, name, id] })
      refs.concat(t["where"].to_s.scan(/\b[a-z][a-z-]*-(?:[cp]\d+|q\d+(?:\.\d+)?)\b/).map { |id| [file, name, id] })
      t["where"].to_s.scan(/\bsection ([a-z][a-z0-9-]*)/).flatten.each { |id| bad.("#{name} names the section #{id}, which is not in the entry") unless text.include?("{##{id}}") }
    end
    missing = FAMILIES - traditions.flat_map { |t| Array(t["family"]) }
    warnings << "#{file}: traditions says nothing of #{missing.join(", ")}" if missing.any?
  end

  (data["problems"] || []).each do |q|
    name = "problem #{q["id"]}"
    need.(q, name, %w[id question kind test status])
    bad.("#{name} does not follow the pattern #{slug}-p1") unless q["id"].to_s =~ /\A#{slug}-p\d+\z/
    one_of.(q["kind"], %w[theorem experiment textual], "#{name} kind")
    one_of.(q["status"], %w[open claimed solved], "#{name} status")
    bad.("#{name} has progress; the field is called findings") if q["progress"]
    bad.("#{name} findings is not a text with a date") unless q["findings"].nil? || (q["findings"].is_a?(String) && q["findings"] =~ /\b20\d\d\b/)
    bad.("#{name} bears_on is not a list") unless q["bears_on"].nil? || q["bears_on"].is_a?(Array)
    ids[q["id"]] << file
  end

  (data["questions"] || []).each do |q|
    name = "question #{q["id"]}"
    need.(q, name, %w[id question conditions outcome])
    bad.("#{name} does not follow the pattern #{slug}-q1") unless q["id"].to_s =~ /\A#{slug}-q\d+\z/
    bad.("#{name} conditions is not a list") unless q["conditions"].is_a?(Array)
    warnings << "#{file}: #{name} held is #{q["held"].inspect}, not one of #{HELD.join(", ")}" unless HELD.include?(q["held"])
    one_of.(q["outcome"], QUESTION_OUTCOME, "#{name} outcome")
    bad.("#{name} is #{q["outcome"]} and names no outcome_claims") if %w[proved dissolved classified].include?(q["outcome"]) && Array(q["outcome_claims"]).empty?
    bad.("#{name} is abandoned, so held must be rejected") if q["outcome"] == "abandoned" && q["held"] != "rejected"
    bad.("#{name} topic is not a list") unless q["topic"].nil? || q["topic"].is_a?(Array)
    Array(q["topic"]).each { |t| one_of.(t, TOPICS.map { |x| x["slug"] } + ["other"], "#{name} topic") }
    one_of.(q["persisted"], %w[lasting lapsed disputed unknown], "#{name} persisted") unless q["persisted"].nil?
    one_of.(q["kind"], %w[theoretical practical], "#{name} kind") if q["kind"]
    one_of.(q["worked_on"], [true, false], "#{name} worked_on") unless q["worked_on"].nil?
    %w[dated case same_question_disputed].each { |f| bad.("#{name} #{f} is not a text") unless q[f].nil? || q[f].is_a?(String) }
    refs.concat(Array(q["outcome_claims"]).map { |id| [file, name, id] })
    (q["condition_links"] || []).each do |link|
      bad.("#{name} has no condition #{link["condition"].inspect}") if Array(link["condition"]).empty? || Array(link["condition"]).any? { |n| !(1..Array(q["conditions"]).size).include?(n) }
      one_of.(link["relation"], %w[same denies], "#{name} condition_links relation")
      refs.concat(Array(link["ids"]).map { |id| [file, name, id] })
    end
    ids[q["id"]] << file
    Array(q["conditions"]).each_index { |i| conditions << "#{q["id"]}.#{i + 1}" }
  end
end

tests = Dir.glob("_tests/*.md").sort
tests.each do |file|
  slug = File.basename(file, ".md")
  text = File.read(file, encoding: "UTF-8")
  data = YAML.safe_load(text[/\A---\n(.*?)\n---\s*\n/m, 1] || "", permitted_classes: [Date]) || {}
  %w[title slug status date tested tested_from].each { |f| errors << "#{file}: the test has no #{f}" if data[f].nil? || data[f] == "" }
  errors << "#{file}: slug is #{data["slug"].inspect}, not #{slug}" unless data["slug"] == slug
  errors << "#{file}: an entry has the same slug" if File.file?("_entries/#{slug}.md")
  errors << "#{file}: status is #{data["status"].inspect}" unless STATUS.include?(data["status"])
  [*data["tested"], *data["tested_from"]].each { |s| errors << "#{file}: there is no entry #{s}" unless File.file?("_entries/#{s}.md") }
  %w[summary sources].each { |id| errors << "#{file}: there is no section #{id}" unless text.include?("{##{id}}") }
end

videos = YAML.safe_load(File.read("_data/videos.yml", encoding: "UTF-8")) || []
videos.each do |v|
  file = "_entries/#{v["entry"]}.md"
  text = File.file?(file) ? File.read(file, encoding: "UTF-8") : ""
  errors << "video #{v["name"]}: #{file} has no section #{v["section"]}" unless text.include?("{##{v["section"]}}")
  %w[mp4 vtt jpg].each { |x| errors << "video #{v["name"]}: assets/video/#{v["name"]}.#{x} is missing" unless File.file?("assets/video/#{v["name"]}.#{x}") }
end

# The outline and tables of a question restate an entry, so they must not name a claim that was withdrawn or a section that is gone.
withdrawn = Dir.glob("_entries/*.md").flat_map { |f| YAML.safe_load(File.read(f, encoding: "UTF-8")[/\A---\n(.*?)\n---\s*\n/m, 1], permitted_classes: [Date])["claims"] || [] }.select { |c| c["withdrawn"] }.map { |c| c["id"] }
Dir.glob("_data/views/*.yml").sort.each do |file|
  view = YAML.safe_load(File.read(file, encoding: "UTF-8"))
  walk = lambda do |x|
    case x
    when Array then x.each(&walk)
    when Hash
      named = [*x["claims"], *x["note_claims"]]
      refs.concat((named + [x["ref"], (x["question"] if x["statements"])].compact).map { |id| [file, "a layout", id] })
      (named & withdrawn).each { |id| errors << "#{file}: names #{id}, which was withdrawn" }
      if x["section"]
        slug, section = x["section"].include?("#") ? x["section"].split("#") : [view["entry"], x["section"]]
        errors << "#{file}: #{slug} has no section #{section}" unless File.file?("_entries/#{slug}.md") && File.read("_entries/#{slug}.md", encoding: "UTF-8").include?("{##{section}}")
      end
      Array(x["rejects"]).each { |n| errors << "#{file}: rejects #{n.inspect}" unless n.is_a?(Integer) }
      x.each_value(&walk)
    end
  end
  walk.(view)
end

TOPICS.each { |t| refs.concat(Array(t["placed"]).map { |id| ["_data/topics.yml", t["slug"], id] }) }
refs.each { |file, name, id| errors << "#{file}: #{name} names #{id}, which is not in any ledger" unless ids.key?(id) || conditions.include?(id) }
ids.each { |id, files| errors << "ID #{id} is used #{files.size} times" if files.size > 1 }
puts warnings.map { |w| "Warning: #{w}" }, errors
puts "#{Dir.glob("_entries/*.md").size} entries, #{tests.size} tests, #{ids.size} claims, problems and questions, #{errors.size} errors"
exit 1 unless errors.empty?
