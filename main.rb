#!/usr/bin/env ruby
#
# NOTE: Usage via `ruby main.rb --file_path=/path/to/my/file.xml`
#
require_relative 'loader'

class ExternalService
  ONE_MEGA_BYTE = 1_048_576.0

  def initialize
    @batch_num = 0
  end

  def call(batch)
    @batch_num += 1
    pretty_print(batch)
  end

private
  def pretty_print(batch)
    products = JSON.parse(batch)
    puts format("\e[1mReceived batch%4d\e[22m", @batch_num)
    puts format('Size: %10.2fMB', (batch.bytesize / ONE_MEGA_BYTE))
    puts format('Products: %8d', products.size)
    puts "\n"
  end
end

file_path = nil

ARGV.each do |arg|
  if arg.start_with?('--file_path=')
    file_path = arg.split('=', 2)[1]
  end
end

if file_path.nil?
  puts "INFO: --file_path was not provided. Falling back to the test file."
  file_path = "tests/config/products-10samples.xml"
end

@service = BatchService.new(file_path)
@service.call(ExternalService.new)
