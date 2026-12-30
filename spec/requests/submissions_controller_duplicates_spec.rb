require 'rails_helper'

RSpec.describe SubmissionsController do
  let(:staff_api) { "#{Settings.submission.url}/api/submissions" }
  let(:saved) { { status: 200, body: { result: true, message: 'HWF-000-001' }.to_json } }
  let(:app_id) { response.location[%r{applications/([0-9a-f-]{36})}, 1] }
  let(:answers) do
    { fee: { paid: false }, national_insurance: { ni_number_present: true, number: 'AB123456C' },
      marital_status: { married: false }, savings_and_investment: { choice: 'less' }, benefit: { on_benefits: true },
      personal_detail: { first_name: 'Ann', last_name: 'Smith' }, apply_type: { applying_method: 'online' } }
  end

  before do
    stub_request(:post, staff_api).to_return(saved)
    get '/session/start'
    app_id
    answers.each { |question, values| answer(question, values) }
  end

  def answer(question, values)
    put "/applications/#{app_id}/questions/#{question}", params: { question => values }
    expect(response).to have_http_status(:redirect)
  end

  def submit(browser = self)
    browser.post "/applications/#{app_id}/submission", params: { locale: 'en', statement: { signed_by: 'applicant' } }
  end

  # A second request from the same browser, with the same cookies.
  def same_browser
    ActionDispatch::Integration::Session.new(Rails.application).tap do |browser|
      cookies.to_hash.each { |name, value| browser.cookies[name] = value }
    end
  end

  it 'sends the application once when it is submitted again' do
    2.times { submit }

    expect(a_request(:post, staff_api)).to have_been_made.once
    expect(response).to redirect_to(confirmation_path(app_id: app_id, locale: 'en'))
  end

  it 'sends the application once on a double click, and both clicks reach the confirmation' do
    stub_request(:post, staff_api).to_return do
      sleep 0.5
      saved
    end
    browsers = Array.new(2) { same_browser }

    browsers.map { |browser| Thread.new { submit(browser) } }.each(&:join)

    expect(a_request(:post, staff_api)).to have_been_made.once
    expect(browsers.map { |browser| browser.response.location }).to all(include("/#{app_id}/confirmation"))
  end

  it 'sends the application again when the answers were changed after submitting' do
    submit
    answer(:personal_detail, first_name: 'Anne', last_name: 'Smith')
    submit

    expect(a_request(:post, staff_api)).to have_been_made.twice
  end

  it 'lets the applicant try again when the staff app did not save the application' do
    stub_request(:post, staff_api).to_return({ status: 200, body: { result: false, message: 'Failed' }.to_json }, saved)
    submit
    expect(response).to redirect_to(summary_path(app_id: app_id, locale: 'en'))
    submit

    expect(response).to redirect_to(confirmation_path(app_id: app_id, locale: 'en'))
  end

  it 'sends the original answers again when a later change failed to save and was undone' do
    submit
    stub_request(:post, staff_api).to_return({ status: 200, body: { result: false, message: 'Failed' }.to_json }, saved)
    answer(:personal_detail, first_name: 'Anne', last_name: 'Smith')
    submit
    answer(:personal_detail, first_name: 'Ann', last_name: 'Smith')
    submit

    expect(a_request(:post, staff_api)).to have_been_made.times(3)
  end

  it 'lets the applicant try again when the staff app timed out' do
    stub_request(:post, staff_api).to_timeout.then.to_return(saved)
    expect { submit }.to raise_error(Net::OpenTimeout)
    submit

    expect(response).to redirect_to(confirmation_path(app_id: app_id, locale: 'en'))
  end
end
