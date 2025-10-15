# frozen_string_literal: true

module Tsuuka
  class Currency
    attr_reader :countries, :name, :code, :number, :minor_units

    def initialize(name:, code:, number:, minor_units:)
      @countries = []
      @name = name
      @code = code
      @number = number
      @minor_units = minor_units
    end
  end
end
