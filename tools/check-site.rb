# frozen_string_literal: true

require "json"
require "nokogiri"
require "uri"
require "yaml"

config = YAML.safe_load_file("_config.yml")
origin = config.fetch("url").downcase + config.fetch("baseurl", "")
Dir.chdir(ARGV.fetch(0, "_site"))

def xml(path)
  Nokogiri::XML(File.read(path)) { |options| options.strict }.remove_namespaces!
end

def check(ok, message)
  abort message unless ok
end

sitemap = xml("sitemap.xml").xpath("//loc").map(&:text)
check(File.read("robots.txt").include?("Sitemap: #{origin}/sitemap.xml"), "Incorrect sitemap in robots.txt")
pages = Dir["**/*.html"]
indexed = []
links = 0
pages.each do |path|
  doc = Nokogiri::HTML5(File.read(path, encoding: "UTF-8"))
  url = origin + "/" + URI::DEFAULT_PARSER.escape(path.delete_suffix("index.html"))
  check(doc.css("main h1").size == 1, "Expected one main heading in #{path}")
  check(!doc.at_css("title")&.text.to_s.empty?, "Missing title in #{path}")
  check(!doc.at_css('meta[name="description"]')&.[]("content").to_s.empty?, "Missing description in #{path}")
  check(doc.at_css('link[rel="canonical"]')&.[]("href") == url, "Incorrect canonical in #{path}")
  check(doc.at_css('meta[property="og:url"]')&.[]("content") == url, "Incorrect Open Graph URL in #{path}")
  schema = JSON.parse(doc.at_css('script[type="application/ld+json"]').text)
  check(schema["url"] == url, "Incorrect structured data URL in #{path}")
  indexed << url unless doc.at_css('meta[name="robots"][content*="noindex"]')

  doc.css("a[href], link[href], img[src], script[src]").each do |element|
    ref = element["href"] || element["src"]
    next if ref.match?(%r{^(?:[a-z]+:|//)}i) && !ref.start_with?(origin + "/")

    target = URI.join(url, URI::DEFAULT_PARSER.escape(ref, /[^[:ascii:]]/))
    file = URI::DEFAULT_PARSER.unescape(target.path).delete_prefix("/")
    file += "index.html" if file.empty? || file.end_with?("/")
    check(File.file?(file), "Broken reference in #{path}: #{ref}")
    links += 1
  end
end
check(indexed.sort == sitemap.sort, "Sitemap mismatch: #{(indexed - sitemap) + (sitemap - indexed)}")
feed = xml("feed.xml")
feed.xpath("//entry/id").each { |id| check(indexed.include?(id.text), "Invalid feed URL: #{id.text}") }
check(Dir["**/*.map"].empty?, "Source maps present in production")
puts "Checked #{pages.size} pages, #{links} internal references, #{indexed.size} sitemap URLs, #{feed.xpath('//entry').size} feed entries."
