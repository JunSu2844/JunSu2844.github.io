# frozen_string_literal: true

# Only published posts with multiple commits need a separate modification date.
Jekyll::Hooks.register :posts, :post_init do |post|
  root = post.site.source
  next unless File.exist?(File.join(root, ".git"))

  dates = IO.popen(["git", "-C", root, "log", "-2", "--format=%aI", "--", post.relative_path], &:readlines)
  post.data["last_modified_at"] ||= dates.first.strip if dates.size == 2
end
