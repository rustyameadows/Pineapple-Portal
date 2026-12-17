require "test_helper"

class BaseStylesTest < ActionView::TestCase
  setup do
    view.extend DocumentsHelper
    view.define_singleton_method(:inline_font_asset_data_uri) { |_path| "data:font/woff2;base64,stub" }
  end

  test "defines the shared print sizes for small text" do
    render partial: "generated_documents/sections/base_styles"

    assert_includes rendered, "--pdf-note-size: 12px;"
    assert_includes rendered, "--pdf-label-size: 13px;"
    assert_includes rendered, "--pdf-body-size: 14px;"
  end

  test "defaults generated template horizontal padding to 0.7 inches" do
    render partial: "generated_documents/sections/base_styles"

    assert_match(/--page-content-padding-x:\s*var\(--generated-document-content-padding-x,\s*0\.7in\)/m, rendered)
  end
end
