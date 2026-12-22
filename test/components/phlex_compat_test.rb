# frozen_string_literal: true

require "test_helper"

# The kit supports Phlex 2 and 3. These pin the behaviours Phlex 3 changed that
# the component API is built on; CI runs them against both majors.
class PhlexCompatTest < Minitest::Test
  include RenderHelper

  class Host < Phlex::HTML
    def view_template
      render PhlexKit::Badge.new(variant: :secondary) { "brace" }
      render(PhlexKit::Badge.new(variant: :secondary)) { "paren" }
    end
  end

  # Phlex 3's `new` ignores a content block, and `render Badge.new { "x" }`
  # binds the braces to `new` — without the shim it renders an empty element.
  def test_content_block_passed_to_new_is_rendered
    assert_equal '<span class="pk-badge primary">x</span>', render(PhlexKit::Badge.new { "x" })
  end

  def test_both_block_styles_render_inside_another_component
    assert_equal '<span class="pk-badge secondary">brace</span><span class="pk-badge secondary">paren</span>',
                 render(Host.new)
  end

  def test_block_given_to_call_wins_over_block_given_to_new
    assert_includes PhlexKit::Badge.new { "new" }.call { "call" }, ">call<"
  end

  # These forward their own &block into an inner component's `new`.
  def test_components_forwarding_a_block_keep_their_content
    assert_includes PhlexKit::AlertDialogCancel.new.call { "Cancel" }, ">Cancel</button>"
    assert_includes PhlexKit::InputGroupButton.new.call { "Go" }, ">Go</button>"
  end

  # Phlex 3's `mix` joins Symbols; `type` takes one value, so the caller's wins.
  def test_caller_type_replaces_a_symbol_default
    [ :submit, "submit" ].each do |type|
      html = render(PhlexKit::SelectTrigger.new(type: type))
      assert_includes html, 'type="submit"'
      refute_includes html, 'type="button'
    end
  end

  def test_type_default_survives_without_a_caller_value
    assert_includes render(PhlexKit::SelectTrigger.new), 'type="button"'
    assert_includes render(PhlexKit::SelectTrigger.new(type: nil)), 'type="button"'
  end
end
