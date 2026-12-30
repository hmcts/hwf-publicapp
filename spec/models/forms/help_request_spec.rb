require 'rails_helper'

RSpec.describe Forms::HelpRequest do
  subject { described_class.new }

  it { is_expected.to validate_presence_of(:name) }
  it { is_expected.to validate_presence_of(:email) }
  it { is_expected.to validate_presence_of(:description) }
  it { is_expected.to validate_length_of(:name).is_at_most(99) }
  it { is_expected.to validate_length_of(:email).is_at_most(99) }
  it { is_expected.to validate_length_of(:description).is_at_most(2000) }
  it { is_expected.to allow_value('ann@example.com', ' ann@example.com ').for(:email) }
  it { is_expected.not_to allow_value('ann', 'ann@example', "ann@example.com\nx").for(:email) }
end
