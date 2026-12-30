require 'rails_helper'

RSpec.describe SensibleIdentifierValidator do
  subject(:form) { Forms::Claim::Et.new(identifier: identifier) }

  context 'when the identifier has only allowed characters' do
    let(:identifier) { '12/AB_3-4' }

    it { is_expected.to be_valid }
  end

  context 'when the identifier has special characters' do
    let(:identifier) { '12<b>' }

    it { is_expected.not_to be_valid }
  end

  context 'when only one line of the identifier is clean' do
    let(:identifier) { "<b>\n1234" }

    it { is_expected.not_to be_valid }
  end

  context 'when the identifier ends with a line break' do
    let(:identifier) { "1234\n" }

    it { is_expected.not_to be_valid }
  end
end
