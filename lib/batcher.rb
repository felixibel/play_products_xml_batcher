require 'json'

class Batcher
  DEFAULT_BATCH_LIMIT_BYTES = 5_000 * 1024 - 100 # 5MB - 100KB of grace

  attr_reader :batch_limit_bytes, :scanned_items, :prescanned_items

  def initialize(batch_limit_bytes: nil)
    @batch_limit_bytes = batch_limit_bytes || DEFAULT_BATCH_LIMIT_BYTES
    @scanned_items = []
    @prescanned_items = []
  end

  def prescan(item)
    @prescanned_items << item
  end

  def commit_prescans
    @scanned_items.concat(@prescanned_items)
    @prescanned_items = []
  end

  def flush
    @scanned_items = []
    @prescanned_items = []
  end

  def all_scans
    (@prescanned_items + @scanned_items)
  end

  def too_full?
    total_byte_size = all_scans.map { |item| item.to_json.bytesize }.sum
    total_byte_size > @batch_limit_bytes
  end
end
