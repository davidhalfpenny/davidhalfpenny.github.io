# ruby script/new.rb a-short-stable-slug
require "fileutils"

slug = ARGV.first
unless ARGV.size == 1 && slug.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/)
  abort "Usage: ruby script/new.rb my-article-title"
end
Dir.chdir(File.expand_path("..", __dir__))
path = "writing/#{slug}/index.md"
FileUtils.mkdir_p(File.dirname(path))
begin
  File.open(path, "wx") { |file| file.write(File.read("script/original.md")) }
rescue Errno::EEXIST
  abort "#{path} already exists. No changes made."
end
puts "Edit #{path}, then run ruby script/check.rb before committing."
