require "minitest/autorun"
require "rexml/document"

class MainLayoutTest < Minitest::Test
  LAYOUT_PATH = File.expand_path("../res/layout/mainlayout.xml", __dir__)

  def test_main_activity_views_are_defined_in_layout
    layout = REXML::Document.new(File.read(LAYOUT_PATH))
    layout_ids = []

    REXML::XPath.each(layout, "//*") do |element|
      element.attributes.each_attribute do |attribute|
        if attribute.prefix == "android" && attribute.name == "id"
          layout_ids << attribute.value.split("/").last
        end
      end
    end

    activity_view_ids = %w[bClick etDisplay rgStyle rbBold rbItalic rbNormal]
    missing_ids = activity_view_ids - layout_ids

    assert_empty missing_ids, "Layout is missing view IDs: #{missing_ids.sort}"
  end
end
