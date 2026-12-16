# frozen_string_literal: true

require 'json'
require 'kramdown'

module JekyllNdChart
  def self.contains_chart_fence?(element)
    if element.type == :codeblock &&
       %w[2dchart 3dchart].include?(element.options[:lang].to_s.downcase)
      return true
    end

    element.children.to_a.any? { |child| contains_chart_fence?(child) }
  end

  def self.document_contains_chart_fence?(content)
    document = Kramdown::Document.new(content, input: 'GFM')
    contains_chart_fence?(document.root)
  end

  def convert_codeblock(element, indent)
    language = element.options[:lang].to_s.downcase
    return super unless %w[2dchart 3dchart].include?(language)

    @jekyll_chart_count = (@jekyll_chart_count || 0) + 1
    chart_id = "jekyll-chart-#{@jekyll_chart_count}"
    chart_kind = language == '2dchart' ? '2d' : '3d'
    source = JSON.generate(element.value).gsub(/[<>&]/) do |character|
      format('\\u%04x', character.ord)
    end

    "#{' ' * indent}<div id=\"#{chart_id}\" class=\"jekyll-chart jekyll-chart--#{chart_kind}\"></div>\n" \
      "#{' ' * indent}<script type=\"application/json\" class=\"jekyll-chart-source\" " \
      "data-chart-kind=\"#{chart_kind}\" data-chart-id=\"#{chart_id}\">#{source}</script>\n"
  end
end

Kramdown::Converter::Html.prepend(JekyllNdChart)

%i[documents pages].each do |scope|
  Jekyll::Hooks.register scope, :pre_render do |item|
    next unless JekyllNdChart.document_contains_chart_fence?(item.content)
    next if item.data['charts'] == true

    raise Jekyll::Errors::FatalException,
          "#{item.path} uses chart fences; set charts: true in its front matter"
  end
end
