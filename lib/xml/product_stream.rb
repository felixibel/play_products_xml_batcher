require 'rexml/streamlistener'

module Xml
  class ProductStream
    include REXML::StreamListener

    def initialize(&block)
      @block = block
      @current_item = nil
      @current_element = nil
      @current_text = ''
    end

    def tag_start(name, attributes)
      if name == 'item'
        @current_item = {}

      elsif @current_item
        @current_element = name
        @current_text = ''
      end
    end

    def text(text)
      @current_text << text if @current_element
    end

    def tag_end(name)
      if name == 'item' && @current_item
        @block.call(@current_item)
        @current_item = nil

      elsif @current_item && @current_element == name

        case name
        when 'g:id'
          @current_item[:id] = @current_text.to_i

        when 'title'
          @current_item[:title] = @current_text

        when 'description'
          @current_item[:description] = @current_text
        end

        @current_element = nil
        @current_text = ''
      end
    end
  end
end
