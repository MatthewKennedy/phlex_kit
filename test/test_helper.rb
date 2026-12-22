# frozen_string_literal: true

require "minitest/autorun"
require "phlex_kit"

# In a Rails app the components autoload via Zeitwerk (engine collapse). For the
# plain unit suite we require them directly — each file is `module PhlexKit; class
# X < BaseComponent`, so load order doesn't matter (cross-refs are render-time).
Dir[File.expand_path("../app/components/phlex_kit/**/*.rb", __dir__)].sort.each do |f|
  require f
end

module RenderHelper
  # Render a Phlex component to an HTML string without booting a full Rails app.
  # Phlex 3 escapes ">" in attribute values and Phlex 2 doesn't. HTML parsers
  # read both the same, so undo it and let the suite assert one spelling
  # (`click->phlex-kit--x#y`). Text content is left as rendered.
  def render(component)
    component.call.gsub(/="[^"]*"/) { |attr| attr.gsub("&gt;", ">") }
  end
end
