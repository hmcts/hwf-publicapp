require 'rails_helper'

RSpec.describe HelpRequestsController do
  let(:email) { instance_double(ActionMailer::MessageDelivery, deliver_now: true) }
  let(:valid) { { name: 'Ann Smith', email: 'ann@example.com', description: 'The page does not load' } }

  before do
    Rails.cache.clear
    allow(NotifyMailer).to receive(:ask_for_help_email).and_return(email)
  end

  after { Rails.cache.clear }

  def ask_for_help(answers = valid, from: '198.51.100.1', locale: 'en')
    post '/ask-for-help', params: { help_request: answers, locale: locale }, env: { 'REMOTE_ADDR' => from }
  end

  it 'sends no more than 5 emails for one visitor in 10 minutes' do
    20.times { ask_for_help }

    expect(email).to have_received(:deliver_now).exactly(5).times
  end

  it 'explains the limit and keeps what the visitor typed' do
    6.times { ask_for_help }

    expect(response).to have_http_status(:too_many_requests)
    expect(response.body).to include('You have asked for help too many times', 'The page does not load')
  end

  it 'explains the limit in Welsh' do
    6.times { ask_for_help(locale: 'cy') }

    expect(response.body).to include(I18n.t('help_requests.too_many', locale: :cy))
    expect(I18n.t('help_requests.too_many', locale: :cy)).not_to eq I18n.t('help_requests.too_many', locale: :en)
  end

  it 'does not limit other visitors' do
    6.times { ask_for_help }
    ask_for_help(from: '198.51.100.2')

    expect(response).to redirect_to(root_path(locale: 'en'))
  end

  it 'lets the visitor ask again after 10 minutes' do
    6.times { ask_for_help }
    travel(11.minutes) { ask_for_help }

    expect(response).to redirect_to(root_path(locale: 'en'))
  end

  it 'does not send very long text or an invalid email address' do
    ask_for_help(valid.merge(description: 'a' * 2001))
    ask_for_help(valid.merge(name: 'a' * 100))
    ask_for_help(valid.merge(email: "#{'a' * 100}@example.com"))
    ask_for_help(valid.merge(email: 'not an email'))

    expect(email).not_to have_received(:deliver_now)
  end
end
