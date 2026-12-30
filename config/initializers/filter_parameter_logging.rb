# Be sure to restart your server when you modify this file.

# Configure parameters to be partially matched (e.g. passw matches password) and filtered from the log file.
# Use this to limit dissemination of sensitive information.
# See the ActiveSupport::ParameterFilter documentation for supported notations and behaviors.
Rails.application.config.filter_parameters += [
  :passw, :secret, :token, :_key, :crypt, :salt, :certificate, :otp, :ssn, :password, :dob, :national_insurance,
  :home_office, :personal_detail, :applicant_address, :contact,
  :help_request, :legal_representative, :probate, :claim, :income, :savings_and_investment, :benefit,
  :dependent, :marital_status, 'over16'
]
