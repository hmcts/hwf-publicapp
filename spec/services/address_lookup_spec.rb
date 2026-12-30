require 'rails_helper'

RSpec.describe AddressLookup do
  subject(:address_lookup) { described_class }

  before {
    Rails.cache.delete('address_lookup')
    stub_request(:post, "https://api.os.uk/oauth2/token/v1").to_return(body: { access_token: "abc" }.to_json)
  }

  after { Rails.cache.delete('address_lookup') }

  describe '#access_token' do
    context 'question' do

      it 'fee_page return nil' do
        expect(address_lookup.access_token(:question)).to be_nil
      end

      it 'applicant_address return data' do
        expect(address_lookup.access_token(:applicant_address)).to eq 'abc'
      end

      it 'legal_representative_detail return data' do
        expect(address_lookup.access_token(:legal_representative_detail)).to eq 'abc'
      end
    end

    it 'does not write the token to the log' do
      allow(Rails.logger).to receive(:info)
      address_lookup.access_token(:applicant_address)
      expect(Rails.logger).not_to have_received(:info).with(/abc/)
    end

    context 'when the token request fails' do
      before do
        stub_request(:post, "https://api.os.uk/oauth2/token/v1").
          to_return({ status: 503, body: 'unavailable' }, { body: { access_token: 'abc' }.to_json })
        allow(Rails.logger).to receive(:error)
      end

      it 'logs the response status' do
        address_lookup.access_token(:applicant_address)
        expect(Rails.logger).to have_received(:error).with(/HTTP 503/)
      end

      it 'does not cache the failure' do
        expect(address_lookup.access_token(:applicant_address)).to be_nil
        expect(address_lookup.access_token(:applicant_address)).to eq 'abc'
      end
    end
  end
end
