require 'minitest/autorun'
require 'json'

describe "BatchService" do
  it "should read the XML file with 10 products" do
    @service = BatchService.new(
      'tests/config/products-10samples.xml',
      batch_limit_bytes: 1750 # Is about the size of 5 product-items
    )

    @external_service = ExternalServiceMock.new
    @service.call(@external_service)

    assert_equal 2, @external_service.call_count, "Didn't batch multiple products"
    assert_equal 2, @external_service.payloads.size

    @external_service.payloads.each do |batch|
      assert_equal 5, JSON.parse(batch).size
    end

    first_batch = JSON.parse(@external_service.payloads.first, symbolize_names: true)
    assert_equal first_batch.first, {
      id: 4531112,
      title: "Zwarte jeans - straight fit",
      description: "<html>Deze zwarte jeans van Angels draag je op alle kleuren. Elke kleerkast heeft dit exemplaar nodig. De broek is gemaakt van een elastiche stof, waardoor hij als gegoten zit rond jouw lichaam. 5-pocketmodel met knop en rits.<br><br>Lengte binnenbeen ca. 78 cm bij maat 38. Straight fit.</html>"
    }
  end
end

class ExternalServiceMock
  attr_reader :call_count, :payloads

  def initialize
    @call_count = 0
    @payloads = []
  end

  def call(batch)
    @call_count += 1
    @payloads << batch
  end
end
