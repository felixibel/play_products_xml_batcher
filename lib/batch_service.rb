require 'debug';
require 'rexml/document'
require_relative 'batcher'
require_relative 'xml/xml_product_stream'

class BatchService
  def initialize(xml_path, batch_limit_bytes: nil)
    @xml_path = xml_path
    @payloads = []
    @batcher = Batcher.new(batch_limit_bytes: batch_limit_bytes)
  end

  def call(service)
    xml_each_product do |xml_item|
      product = item_to_hash(xml_item)

      @batcher.prescan(product)

      if @batcher.too_full?
        service.call(@batcher.all_scans)
        @batcher.flush
      end

      @batcher.commit_prescans
    end

    service.call(@batcher.all_scans)
    @batcher.flush
  end

  private

  def xml_each_product(&block)
    raise "No block given" unless block_given?

    xml_listener = XmlProductStream.new(&block)
    File.open(@xml_path) do |file|
      REXML::Document.parse_stream(file, xml_listener)
    end
  end

  def item_to_hash(xml_item)
    {
      id: xml_item[:id],
      title: xml_item[:title],
      description: xml_item[:description],
    }
  end
end
