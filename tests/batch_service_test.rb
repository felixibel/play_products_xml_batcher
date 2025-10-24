
require 'minitest/autorun'
require_relative '../lib/batch_service'

describe "BatchService" do
  it "should read the XML file with 10 products" do
    @service = BatchService.new(
      'tests/config/products-10samples.xml',
      batch_limit_bytes: 2000 # Is about the size of 5 product-items
    )

    @external_service = ExternalServiceMock.new
    @service.call(@external_service)

    assert_equal 2, @external_service.call_count, "Didn't batch multiple products"
    assert_equal 2, @external_service.payloads.size
    assert_equal @external_service.payloads.first&.first, {
      id: 4530708,
      title: "Zwarte denim met ritszakjes - skinny fit",
      description: "<html>Zwarte denim met stoere ritszakjes. Een slim fit model in soepel stretchmateriaal. Deze denim trek je makkelijk aan! Met zwarte knop en rits. <br><br>Lengte buitenbeen ca. 100 cm, binnenbeen ca. 76 cm bij W 36.</html>"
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
