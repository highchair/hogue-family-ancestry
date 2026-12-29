# frozen_string_literal: true

# Checks the links between _people and _data/children.yml.
#
# Fails the build when:
#   - a `- child:` value looks like a slug but no file in _people has that slug.
#     Plain-text children are allowed: they contain spaces and do not start
#     with a year, "unk-" or "unknown-".
#   - a partner's `union:` value matches no `partnership:` and does not start
#     with that person's own slug (usually a renamed slug).
#
# Warns when an unmatched `union:` does start with the person's own slug. That
# is either a union with no children listed yet, or a misspelled spouse name.
module CheckChildren
  SLUG_PREFIX = /\A\s*(\d{4}|unk|unknown)-/

  def self.broken(unions, slugs)
    Array(unions).flat_map do |union|
      Array(union['children']).filter_map do |entry|
        value = entry['child'].to_s
        next if slugs.include?(value)
        next unless value !~ /\S\s+\S/ || value =~ SLUG_PREFIX

        "  child #{value.inspect} under partnership #{union['partnership'].inspect}"
      end
    end
  end

  # Returns [errors, warnings] for `union:` values with no matching partnership.
  def self.unmatched_unions(unions, people)
    keys = Array(unions).map { |union| union['partnership'] }
    errors = []
    warnings = []
    people.each do |person|
      Array(person['partners']).each do |partner|
        value = partner['union'].to_s
        next if value.empty? || keys.include?(value)

        list = value.start_with?("#{person['slug']} ") ? warnings : errors
        list << "  union #{value.inspect} in _people file #{person['slug'].inspect}"
      end
    end
    [errors, warnings]
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  people = site.collections['people'].docs.map(&:data)
  unions = site.data['children']

  children = CheckChildren.broken(unions, people.map { |person| person['slug'] })
  errors, warnings = CheckChildren.unmatched_unions(unions, people)

  warnings.each { |line| Jekyll.logger.warn 'Check links:', "no partnership for#{line}" }

  problems = children + errors
  next if problems.empty?

  raise Jekyll::Errors::FatalException,
        "#{problems.size} broken link(s) between _people and _data/children.yml:\n#{problems.join("\n")}"
end
