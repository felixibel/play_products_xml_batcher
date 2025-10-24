#!/usr/bin/env ruby

Dir.glob('tests/**/*.rb').each { |f| require_relative f }
