require 'rails_helper'

RSpec.describe HomeController do
  before do
    cookies[:cookie_setting] = choice if choice
    get '/cookies'
  end

  context 'when the visitor has not chosen' do
    let(:choice) { nil }

    it { expect(response.body).not_to include('googletagmanager.com') }
  end

  context 'when the visitor rejected analytics' do
    let(:choice) { 'false' }

    it { expect(response.body).not_to include('googletagmanager.com') }
  end

  context 'when the visitor accepted analytics' do
    let(:choice) { 'true' }

    it { expect(response.body).to include('googletagmanager.com/gtm.js', 'googletagmanager.com/ns.html') }
  end
end
