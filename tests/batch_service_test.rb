
require 'minitest/autorun'
require_relative '../lib/batch_service'

describe "BatchService" do
  it "should read the XML file with 10 products" do
    @service = BatchService.new('tests/config/products-10samples.xml')
    @external_service = ExternalServiceMock.new
    @service.call(@external_service)

    # TODO: Later batch it! Not 10 (per product), but 2 with 5 items please.
    assert_equal 10, @external_service.call_count, "Didn't batch multiple products"
    assert_equal 10, @external_service.payloads.size
    assert_equal @external_service.payloads.first, {
      id: 4530607,
      title: "Blauwe jeans - skinny fit",
      description: "<html>Deze donkerblauwe jeans met oranje stiksels van Angels is een echte klassieker. Deze jeans kan je met elke blouse en elke trui uit je kleerkast dragen. De skinny fit, sluit mooi aan rond de benen. De broek is gemaakt van een elastische stof, waardoor hij als gegoten zit rond jouw lichaam. 5-pocketmodel met knop en rits.<br><br>Lengte binnenbeen ca. 77 cm bij maat 34. Skinny fit.</html>",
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
