require 'rails_helper'

RSpec.describe ActiveSupport::ParameterFilter do
  subject(:filter) { described_class.new(Rails.application.config.filter_parameters) }

  # Only add a form here if none of its answers are personal information.
  let(:not_personal) do
    ['applying_on_behalf', 'apply_type', 'base_range', 'cookie/setting_form', 'fee', 'form_name',
     'reference_confirm', 'statement']
  end

  let(:form_ids) do
    forms = Rails.root.join('app/models/forms')
    forms.glob('**/*.rb').map { |file| file.relative_path_from(forms).to_s.delete_suffix('.rb').camelize.prepend('Forms::') }.
      map(&:constantize).select { |form| form < Forms::Base }.map { |form| form.new.id }
  end

  it 'hides the answers of every form that can hold personal information' do
    logged = form_ids.reject { |id| filter.filter(id => { 'answer' => 'x' })[id] == '[FILTERED]' }

    expect(form_ids).to include('help_request', 'probate', 'claim/default')
    expect(logged).to match_array(not_personal)
  end
end
