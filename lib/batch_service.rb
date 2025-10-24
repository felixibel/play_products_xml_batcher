require 'debug';
require 'rexml/document'
require_relative 'batcher'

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

    # TODO: Stream this XML file for a lower memory footprint
    xml_string = File.read(@xml_path)
    doc = REXML::Document.new(xml_string)

    doc.elements.each('rss/channel/item') do |item|
      block.call(item)
    end
  end

  def item_to_hash(xml_item)
    {
      id: xml_item.elements['g:id']&.text&.to_i,
      title: xml_item.elements['title']&.text,
      description: xml_item.elements['description']&.text,
    }
  end
end
