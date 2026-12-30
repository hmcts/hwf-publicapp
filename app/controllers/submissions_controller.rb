class SubmissionsController < ApplicationController
  before_action :validate_app_id
  before_action :redirect_if_storage_unstarted

  def create
    statement_check
  end

  def confirmation_route(online_application)
    if online_application.refund?
      refund_confirmation_path
    else
      confirmation_path
    end
  end

  private

  def submit_service
    @submit_service ||= SubmitApplication.new(Settings.submission.url, Settings.submission.token, params[:locale])
  end

  def submit
    finished = storage.with_submission_lock do
      already_submitted? ? redirect_to(confirmation_route(online_application)) : send_application
    end
    redirect_with_submission_error unless finished
  end

  def send_application
    response = submit_service.post(online_application)
    storage.submission_result = response
    storage.submitted_digest = response[:result] ? application_digest : nil

    if response[:result]
      redirect_to(confirmation_route(online_application))
    else
      report_failed_save(response)
      redirect_with_submission_error
    end
  end

  def report_failed_save(response)
    Sentry.capture_message('Staff app could not save the application', level: :error, extra: {
                             staff_app_message: response[:message],
                             blank_required_fields: online_application.blank_required_fields
                           })
  end

  # Changed answers give a different digest, so they are still sent.
  def already_submitted?
    storage.submitted_digest == application_digest
  end

  def application_digest
    Digest::SHA256.hexdigest(online_application.to_json)
  end

  def redirect_with_submission_error
    flash[:error] = I18n.t('.confirmation.submission_error')
    redirect_to(summary_path)
  end

  def statement_params
    params.require(@form.id).permit(@form.permitted_attributes).to_h
  rescue ActionController::ParameterMissing
    @form_error = I18n.t('.confirmation.submission_statement_error')
    {}
  end

  def statement_check
    return redirect_incomplete if summary.incomplete?

    check_statement_and_submit
  end

  def check_statement_and_submit
    @form = Forms::Statement.new

    @form.update_attributes(statement_params)
    if @form.valid?
      save_statement_form
      submit
    else
      flash[:error] = @form_error || I18n.t('.confirmation.submission_error')
      flash[:statement_blank] = true
      redirect_to(summary_path)
    end
  end

  def redirect_incomplete
    flash[:error] = I18n.t('.summary.invalid_footer')
    redirect_to(summary_path)
  end

  def save_statement_form
    storage.save_form(@form)
    online_application.statement_signed_by = @form.signed_by
  end
end
