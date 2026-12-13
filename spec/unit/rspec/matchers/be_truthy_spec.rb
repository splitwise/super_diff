# frozen_string_literal: true

require 'spec_helper'

RSpec.describe "RSpec's `be_truthy` matcher" do
  describe '#description' do
    it 'does not inspect the actual value after a successful match' do
      actual = Object.new
      def actual.attributes_for_super_diff
        raise 'unexpected inspection'
      end

      matcher = be_truthy
      expect(actual).to matcher

      expect(matcher.description).to eq('be truthy')
    end

    it 'returns the correct output' do
      expect(be_truthy.description).to eq('be truthy')
    end
  end
end
