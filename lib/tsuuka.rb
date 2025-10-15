# frozen_string_literal: true

require 'rexml/document'
require_relative 'tsuuka/version'
require_relative 'tsuuka/currency'

module Tsuuka
  class NotFound < StandardError; end

  def self.load
    return @data unless @data.nil?
    file = File.new("#{File.dirname(__FILE__)}/../data/list-one.xml")
    document = REXML::Document.new(file)
    currency_table = document.root.elements['/ISO_4217/CcyTbl']
    currencies = currency_table.elements.each_with_object({}) do |currency_entry, memo|
      elements = currency_entry.elements
      code = elements['Ccy']&.text || ''
      unless code.empty?
        memo.fetch(
          code,
          Currency.new(
            name: elements['CcyNm']&.text || '',
            code:,
            number: elements['CcyNbr']&.text || '',
            minor_units: elements['CcyMnrUnts']&.text || ''
          )
        ) => currency
        currency.countries << elements['CtryNm']&.text || ''
        memo[code] = currency unless memo.key?(code)
      end
    end
    @data = currencies
  end

  def self.exists?(code: nil, number: nil)
    case [code, number]
    in [String, nil] then @data.key?(code)
    in [nil, String] then @data.values.any? { it.number == number }
    else                  raise ArgumentError
    end
  end

  def self.codes
    @data.keys
  end

  def self.find(code)
    code => String rescue raise ArgumentError
    @data.fetch(code) rescue raise NotFound
  end

  def self.find_by(code: nil, number: nil)
    case [code, number]
    in [String, nil] then @data.fetch(code, nil)
    in [nil, String] then @data.values.find { it.number == number }
    else                  raise ArgumentError
    end
  end

  def self.all
    @data.values
  end
end

Tsuuka.load
