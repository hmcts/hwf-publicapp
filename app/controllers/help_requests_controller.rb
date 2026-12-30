class HelpRequestsController < ApplicationController
  # Per visitor IP address, see CHANGELOG.md
  rate_limit to: 5, within: 10.minutes, only: :create, with: :too_many_requests

  def new
    form
  end

  def create
    form.update_attributes(help_request_params)

    if form.valid?
      NotifyMailer.ask_for_help_email(form).deliver_now
      flash[:info] = I18n.t('help_requests.success')
      redirect_to(root_path)
    else
      render :new
    end
  end

  private

  def too_many_requests
    form.update_attributes(help_request_params)
    form.errors.add(:description, I18n.t('help_requests.too_many'))
    render :new, status: :too_many_requests
  end

  def form
    @form ||= Forms::HelpRequest.new
  end

  def help_request_params
    params.require(form.id).permit(*form.permitted_attributes).to_h
  end
end
