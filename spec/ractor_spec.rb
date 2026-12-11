# frozen_string_literal: true

require 'spec_helper'

# JRuby and TruffleRuby have no Ractor at all; Ractor#value, which these
# examples rely on, came with Ruby 4.0.
ractor_value = defined?(Ractor) && Ractor.method_defined?(:value)

RSpec.describe 'Ractor compatibility', if: ractor_value do # rubocop:disable RSpec/DescribeClass
  around do |example|
    experimental = Warning[:experimental]
    Warning[:experimental] = false
    example.run
  ensure
    Warning[:experimental] = experimental
  end

  it 'reads the version inside a non-main Ractor' do
    version = Ractor.new { AjaxDatatablesRails::VERSION::STRING }.value

    expect(version).to match(/\A\d+\.\d+\.\d+/)
  end

end
