require 'rails_helper'

class TestModel
  include ActiveModel::Validations

  def initialize(attributes = {})
    @attributes = attributes
  end

  def read_attribute_for_validation(key)
    @attributes[key]
  end
end

class TestSensibleName < TestModel
  validates :first_name, sensible_name: true
end

RSpec.describe SensibleNameValidator do

  it "is valid for an input with no special characters" do
    expect(TestSensibleName.new(:first_name => 'name')).to be_valid

  end

  it "is valid for an input with accented characters" do
    expect(TestSensibleName.new(:first_name => 'ÁÉÍÓÚ')).to be_valid

  end

  it 'is not valid for an input with special characters' do
    expect(TestSensibleName.new(:first_name => 'qwe<@£$%^&*(')).not_to be_valid

  end

  it 'is not valid when only one line of the input is clean' do
    expect(TestSensibleName.new(:first_name => "<b>qwe</b>\nname")).not_to be_valid
  end

  it 'is not valid for an input ending with a line break' do
    expect(TestSensibleName.new(:first_name => "name\n")).not_to be_valid
  end
end
