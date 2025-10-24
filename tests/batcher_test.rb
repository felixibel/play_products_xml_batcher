
require 'minitest/autorun'
require 'json'
require_relative '../lib/batcher'

describe "BatcherTest" do

  describe "prescan" do
    it "should allow to prescan" do
      batcher = Batcher.new
      batcher.prescan(sample_product)
      assert batcher.all_scans.include?(sample_product)
    end
  end

  describe "commit_prescans" do
    it "should add the prescans to the scans" do
      batcher = Batcher.new

      assert_equal 0, batcher.scanned_items.size
      assert_equal 0, batcher.prescanned_items.size

      batcher.prescan(sample_product)
      batcher.prescan(sample_product_2)

      assert_equal 0, batcher.scanned_items.size
      assert_equal 2, batcher.prescanned_items.size

      batcher.commit_prescans
      assert_equal 2, batcher.scanned_items.size
      assert_equal 0, batcher.prescanned_items.size
    end
  end

  describe "flush" do
    it "should flush all scans and prescans" do
      batcher = Batcher.new
      batcher.prescan(sample_product)
      batcher.commit_prescans
      batcher.prescan(sample_product_2)
      assert_equal 1, batcher.scanned_items.size
      assert_equal 1, batcher.prescanned_items.size

      batcher.flush
      assert 1, batcher.scanned_items.empty?
      assert 1, batcher.prescanned_items.empty?
    end
  end

  describe "too_full?" do
    it "return a bool depending if the bite-size is beyond its limits" do
      bytes_for_about_one = sample_product.to_json.bytesize + 1

      batcher = Batcher.new(batch_limit_bytes: bytes_for_about_one)
      batcher.prescan(sample_product)
      assert_equal false, batcher.too_full?

      batcher.prescan(sample_product_2)
      assert_equal true, batcher.too_full?
    end
  end
end

def sample_product
  {
    id: 4530607,
    title: "SOME_TITLE",
    description: "SOME_DESCRIPTION",
  }
end

def sample_product_2
  prod = sample_product
  prod[:id] = 4530608
  prod
end
