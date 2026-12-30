def ask_for_help(email)
  fill_in 'help_request_name', with: 'Ann Smith'
  fill_in 'help_request_email', with: email
  fill_in 'help_request_description', with: 'The page does not load'
  find_by_id('continue-button').click
end

Given('I am on the technical help page') do
  Rails.cache.clear # resets the rate limit
  visit '/ask-for-help?locale=en'
end

Given('I am on the Welsh technical help page') do
  Rails.cache.clear # resets the rate limit
  visit '/ask-for-help?locale=cy'
end

When('I ask for help with the email address {string}') do |email|
  ask_for_help(email)
end

# An invalid email address, so that nothing is sent to GOV.UK Notify; every attempt counts.
When('I ask for help {int} times') do |times|
  times.times { ask_for_help('not an email') }
end

Then('I see the technical help error {string}') do |message|
  expect(page).to have_css('.govuk-error-summary', text: message)
  expect(page).to have_css('.govuk-form-group--error .govuk-error-message', text: message)
end
