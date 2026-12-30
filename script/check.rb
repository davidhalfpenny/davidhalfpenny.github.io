# Run with ruby script/check.rb. No Jekyll or extra gems required.
require "yaml"
require "date"
require "uri"

Dir.chdir(File.expand_path("..", __dir__))
works = YAML.safe_load_file("_data/works.yml")
abort "Expected a non-empty list of works" unless works.is_a?(Array) && !works.empty?
images = Dir.children("assets/works")
seen = {}
base = YAML.safe_load_file("_config.yml").fetch("url")

def check_fields(work, label, images, original: false)
  abort "#{label}: expected a mapping" unless work.is_a?(Hash)
  required = %w[title excerpt date category medium]
  required += original ? %w[layout] : %w[publication url]
  required += %w[image alt] if !original || work.key?("image")
  allowed = required + (required.include?("image") ? %w[credit poster] : [])
  unknown = work.keys - allowed
  abort "#{label}: unexpected fields #{unknown.join(', ')}" unless unknown.empty?
  (required + (work.keys & ["credit"])).each do |key|
    value = work[key]
    abort "#{label}: missing or invalid #{key}" unless value.is_a?(String) && !value.strip.empty?
  end
  if work.key?("poster") && ![true, false].include?(work["poster"])
    abort "#{label}: poster must be true or false"
  end
  date = work["date"]
  abort "#{label}: use a quoted YYYY-MM-DD date" unless Date.iso8601(date).iso8601 == date
  if (image = work["image"])
    abort "#{label}: missing artwork #{image}" unless images.include?(image) && File.file?("assets/works/#{image}")
  end
rescue Date::Error
  abort "#{label}: invalid date, use a quoted YYYY-MM-DD"
end

works.each_with_index do |work, index|
  label = "Entry #{index + 1}"
  check_fields(work, label, images)
  url = URI.parse(work["url"])
  abort "#{label}: expected HTTPS URL" unless url.is_a?(URI::HTTPS) && url.host
  abort "#{label}: duplicate URL #{url}" if seen[url]
  seen[url] = true
rescue URI::InvalidURIError => error
  abort "#{label}: #{error.message}"
end

originals = Dir.glob("writing/**/*").select { |path| File.file?(path) }
originals.each do |path|
  match = path.match(%r{\Awriting/([a-z0-9]+(?:-[a-z0-9]+)*)/index\.md\z})
  abort "#{path}: use writing/my-slug/index.md. Put artwork in assets/works/." unless match
  url = URI.parse("#{base}/writing/#{match[1]}/")
  abort "#{path}: already listed in _data/works.yml" if seen[url]
  header = File.read(path).match(/\A---\r?\n(.*?)^---[ \t]*\r?\n(.*)\z/m)
  abort "#{path}: enclose the YAML header between --- lines" unless header
  work = YAML.safe_load(header[1])
  check_fields(work, path, images, original: true)
  abort "#{path}: use layout: original" unless work["layout"] == "original"
  if header[2].strip.empty? || header[2].include?("Replace this paragraph") ||
     work.values.any? { |value| value.to_s.start_with?("Replace with ") }
    abort "#{path}: replace all template text and add the article body"
  end
rescue Psych::Exception => error
  abort "#{path}: check YAML syntax and quote the date. #{error.message}"
end
puts "Checked #{works.length} external works and #{originals.length} originals."
