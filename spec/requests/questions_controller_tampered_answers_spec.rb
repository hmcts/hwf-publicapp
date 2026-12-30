require 'rails_helper'

# Requests a browser would not send on its own: values changed by hand.
RSpec.describe QuestionsController do
  let(:app_id) { response.location[%r{applications/([0-9a-f-]{36})}, 1] }

  before do
    get '/session/start'
    app_id
    answer(:fee, paid: false)
  end

  def answer(question, values)
    put "/applications/#{app_id}/questions/#{question}", params: { question => values }
  end

  describe 'number of children' do
    def age_boxes
      response.body.scan('name="dependent[children_bands][]"').size
    end

    it 'shows at most 50 age boxes when the number is far too high' do
      answer(:dependent, children_number: '5000', children_bands: ['one'])

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('You must enter a number of 50 or less')
      expect(age_boxes).to eq(50)
    end

    it 'offers up to 50 children' do
      get "/applications/#{app_id}/questions/dependent"

      expect(response.body).to include('<option value="50">50</option>')
      expect(response.body).not_to include('<option value="51">51</option>')
    end

    it 'shows the page when the number is negative' do
      answer(:dependent, children_number: '-5')

      expect(response).to have_http_status(:ok)
      expect(age_boxes).to eq(1)
    end

    it 'asks for the missing age ranges' do
      answer(:dependent, children_number: '3', children_bands: ['one'])

      expect(response).to have_http_status(:ok)
      expect(age_boxes).to eq(3)
    end
  end

  describe 'partner names' do
    let(:names) { { first_name: 'Ann', last_name: 'Smith', partner_last_name: 'Smith' } }

    before do
      answer(:national_insurance, ni_number_present: true, number: 'AB123456C')
      answer(:marital_status, married: true)
    end

    it 'checks them even when the request says there is no partner or NI number' do
      answer(:personal_detail, names.merge(partner_first_name: '<b>Bob</b>', is_married: true, ni_number_present: false))

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Must not contain special characters')
    end

    it 'requires them even when the request says there is no partner' do
      answer(:personal_detail, names.merge(is_married: false, ni_number_present: false))

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('partner&#39;s first name')
    end

    it 'accepts valid names' do
      answer(:personal_detail, names.merge(partner_first_name: 'Bob'))

      expect(response).to have_http_status(:redirect)
    end
  end
end
