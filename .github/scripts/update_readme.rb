#!/usr/bin/env ruby
# frozen_string_literal: true

# Regenerates the "Available Casks" table in README.md from Casks/*.rb.
# The table is written between the START/END markers below; everything else
# in README.md is left untouched.

ROOT = File.expand_path("../..", __dir__)
README = File.join(ROOT, "README.md")
CASKS_DIR = File.join(ROOT, "Casks")

START_MARKER = "<!-- CASKS:START -->"
END_MARKER = "<!-- CASKS:END -->"

# Matches a double-quoted Ruby string literal, allowing escaped characters.
STRING = /"((?:[^"\\]|\\.)*)"/.freeze

# GoReleaser writes newlines/tabs in `description` as \n, \t, \r escapes.
WHITESPACE_ESCAPES = { "n" => "\n", "t" => "\t", "r" => "\r" }.freeze

def unescape(text)
  text.gsub(/\\(.)/) { WHITESPACE_ESCAPES.fetch(Regexp.last_match(1), Regexp.last_match(1)) }
end

def read_utf8(path)
  File.read(path, encoding: "UTF-8")
end

def stanza(source, name)
  match = source.match(/^\s*#{name}\s+#{STRING}/)
  match && unescape(match[1])
end

def table_cell(text)
  text.to_s.gsub("|", "\\|").gsub(/\s+/, " ").strip
end

casks = Dir.glob(File.join(CASKS_DIR, "**", "*.rb")).map do |path|
  source = read_utf8(path)
  token = source[/^\s*cask\s+#{STRING}/, 1] || File.basename(path, ".rb")
  {
    token: token,
    desc: stanza(source, "desc"),
    homepage: stanza(source, "homepage"),
  }
end.sort_by { |cask| cask[:token] }

rows = casks.map do |cask|
  name = "`#{cask[:token]}`"
  name = "[#{name}](#{cask[:homepage]})" if cask[:homepage] && !cask[:homepage].empty?
  "| #{name} | #{table_cell(cask[:desc])} |"
end
rows = ["| _None yet_ | |"] if rows.empty?

table = [
  "| Cask | Description |",
  "| ---- | ----------- |",
  *rows,
].join("\n")

readme = read_utf8(README)
pattern = /#{Regexp.escape(START_MARKER)}.*?#{Regexp.escape(END_MARKER)}/m
abort "README.md is missing #{START_MARKER} / #{END_MARKER} markers" unless readme.match?(pattern)

updated = readme.sub(pattern) { "#{START_MARKER}\n#{table}\n#{END_MARKER}" }

if updated == readme
  puts "README.md is already up to date (#{casks.size} cask(s))"
else
  File.write(README, updated)
  puts "Updated README.md (#{casks.size} cask(s))"
end
