require 'minitest/autorun'
require 'rexml/document'
require_relative '../../lib/xml/xml_product_stream'

describe "XmlProductStream" do
  describe "parsing multiple items" do
    it "should extract all items" do
      products = []

      stream = XmlProductStream.new do |item|
        products << item
      end

      REXML::Document.parse_stream(sample_xml_multiple_items, stream)

      assert_equal 2, products.size

      assert_equal 4532526, products[0][:id]
      assert_equal "Donkerblauwe denim met slangenprint - straight fit", products[0][:title]
      assert products[0].has_key?(:description)

      assert_equal 4530405, products[1][:id]
      assert_equal "Zwarte denim met strass - skinny fit", products[1][:title]
      assert products[1].has_key?(:description)
    end
  end

  describe "handling empty items" do
    it "should still call the block with an empty hash" do
      products = []

      stream = XmlProductStream.new do |item|
        products << item
      end

      REXML::Document.parse_stream(sample_xml_empty_item, stream)

      assert_equal 1, products.size
      assert_equal({}, products[0])
    end
  end
end

def sample_xml_multiple_items
  <<~XML
    <?xml version='1.0' encoding='utf-8'?>
    <rss version='2.0' xmlns:g="http://base.google.com/ns/1.0">
      <channel>
        <item>
            <description>&lt;html&gt;Funky, deze donkerblauwe stretchdenim met subtiele slangenprint. De print in reliëf geeft de broek pit en karakter. Een handig 5-pocketmodel met zilverkleurige knop en rits. Straight fit.&lt;br&gt;&lt;br&gt;Lengte binnenbeen ca. 80 cm bij W 34.&lt;/html&gt;</description>
            <g:id>4532526</g:id>
            <g:image_link>https://cdn.e5mode.be/products/webshop/base/donkerblauwe-denim-met-slangenprint-straight-fit-angels-4532526.jpg</g:image_link>
            <g:price>0.00</g:price>
            <g:sale_price>49.98</g:sale_price>
            <link>https://www.e5mode.be/nl/angels-donkerblauwe-denim-met-slangenprint-straight-fit-253340030-4532526?channable=00da03696400323833383833f0</link>
            <title>Donkerblauwe denim met slangenprint - straight fit</title>
        </item>
        <item>
            <description>&lt;html&gt;Een donkerblauwe denim met subtiele strass steentjes op de voorste steekzakken. Een handig 5-pocketmodel met zilverkleurige knop en rits. Skinny fit. &lt;br&gt;&lt;br&gt;Lengte buitenbeen ca. 101 cm, binnenbeen ca. 74 cm bij W 34.&lt;/html&gt;</description>
            <g:id>4530405</g:id>
            <g:image_link>https://cdn.e5mode.be/products/webshop/base/zwarte-denim-met-strass-skinny-fit-angels-4530405.jpg</g:image_link>
            <g:price>0.00</g:price>
            <g:sale_price>44.98</g:sale_price>
            <link>https://www.e5mode.be/nl/angels-zwarte-denim-met-strass-skinny-fit-74125730-4530405?channable=00da0369640032383339363430</link>
            <title>Zwarte denim met strass - skinny fit</title>
        </item>
      </channel>
    </rss>
  XML
end

def sample_xml_empty_item
  <<~XML
    <?xml version='1.0' encoding='utf-8'?>
    <rss version='2.0' xmlns:g="http://base.google.com/ns/1.0">
      <channel>
        <item>
        </item>
      </channel>
    </rss>
  XML
end
