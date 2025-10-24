#!/usr/bin/env ruby

require_relative 'loader'

Dir.glob('tests/**/*.rb').each { |f| require_relative f }
