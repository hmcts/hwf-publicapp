require 'rails_helper'

RSpec.describe Forms::LegalRepresentativeDetail do
  subject(:form) { described_class.new(params) }

  let(:params) {
    {
      legal_representative_first_name: 'John',
      legal_representative_last_name: 'Lawyer',
      legal_representative_organisation_name: 'Law and Co',
      legal_representative_email: 'law@co.com',
      legal_representative_position: 'lawyer',
      street: 'Treadlneedl',
      postcode: 'N103EE',
      town: 'London'
    }
  }

  describe 'validation' do
    let(:params) { {} }
    let(:error_messages) { form.errors.messages }

    before do
      form.valid?
    end

    it { expect(error_messages[:legal_representative_first_name].first).to eq 'Please enter first name' }
    it { expect(error_messages[:legal_representative_last_name].first).to eq 'Please enter last name' }
    it { expect(error_messages[:street].first).to eq 'Enter your house number and street' }
    it { expect(error_messages[:postcode].first).to eq 'Enter your postcode' }
    it { expect(error_messages[:town].first).to eq 'Enter your town or city' }
  end

  describe 'sanitise email' do
    before do
      params.merge!(legal_representative_email: ' law@co.com ')
    end

    it 'remove blank spaces from email address' do
      expect(form.valid?).to be true
    end
  end

  describe 'do not sanitise blank email' do
    before do
      params.merge!(legal_representative_email: nil)
    end

    it 'remove blank spaces from email address' do
      expect(form.valid?).to be true
    end
  end

  describe 'only letters for position' do
    let(:position) { nil }

    before do
      params.merge!(legal_representative_position: position)
    end

    context 'nil' do
      let(:position) { nil }

      it { expect(form.valid?).to be true }
    end

    context 'digits' do
      let(:position) { '1test' }

      it { expect(form.valid?).to be false }
    end

    context 'spaces' do
      let(:position) { 'test test' }

      it { expect(form.valid?).to be true }
    end

  end

  [:legal_representative_organisation_name, :legal_representative_position].each do |field|
    describe "length of #{field}" do
      it 'allows 99 characters' do
        expect(described_class.new(params.merge(field => 'a' * 99))).to be_valid
      end

      it 'rejects 100 characters' do
        form = described_class.new(params.merge(field => 'a' * 100))
        form.valid?
        expect(form.errors[field].first).to include('must be less than 100 characters')
      end
    end
  end
end
