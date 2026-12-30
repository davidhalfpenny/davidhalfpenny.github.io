# Run with ruby script/check.rb. No Jekyll or extra gems required.
require "yaml"
require "date"
require "uri"

Dir.chdir(File.expand_path("..", __dir__))
works = YAML.safe_load_file("_data/works.yml")
abort "Expected a non-empty list of works" unless works.is_a?(Array) && !works.empty?
required = %w[title publication excerpt url date category medium image alt]
images = Dir.children("assets/works")
seen = {}
works.each_with_index do |work, index|
  label = "Entry #{index + 1}"
  abort "#{label} must be a mapping" unless work.is_a?(Hash)
  required.each do |key|
    value = work[key]
    abort "#{label}: missing or invalid #{key}" unless value.is_a?(String) && !value.strip.empty?
  end
  unknown = work.keys - required - %w[poster credit]
  abort "#{label}: unexpected fields #{unknown.join(', ')}" unless unknown.empty?
  if work.key?("poster") && ![true, false].include?(work["poster"])
    abort "#{label}: poster must be true or false"
  end
  date = work["date"]
  abort "#{label}: expected YYYY-MM-DD" unless Date.iso8601(date).iso8601 == date
  url = URI.parse(work["url"])
  abort "#{label}: expected HTTPS URL" unless url.is_a?(URI::HTTPS) && url.host
  abort "#{label}: duplicate URL #{url}" if seen[url]
  seen[url] = true
  image = work["image"]
  abort "#{label}: missing artwork #{image}" unless images.include?(image) && File.file?("assets/works/#{image}")
rescue Date::Error, URI::InvalidURIError => error
  abort "#{label}: #{error.message}"
end
puts "Checked #{works.length} works."
