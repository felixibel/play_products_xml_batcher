require 'rexml/document'

class BatchService
  def initialize(xml_path, batch_limit_bytes: nil)
    @xml_path = xml_path
    @payloads = []
    @batcher = Batcher.new(batch_limit_bytes: batch_limit_bytes)
  end

  def run(service)
    xml_each_product do |xml_item|
      product = item_to_hash(xml_item)

      @batcher.prescan(product)

      if @batcher.too_full?
        service.call(@batcher.all_scans.to_json)
        @batcher.flush
      end

      @batcher.commit_prescans
    end

    return if @batcher.all_scans.empty?

    service.call(@batcher.all_scans.to_json)
    @batcher.flush
  end

  private

  def xml_each_product(&block)
    xml_listener = Xml::ProductStream.new(&block)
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
