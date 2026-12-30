class SensibleAddressValidator < ActiveModel::EachValidator
  REGEX = /\A[a-zA-Z0-9 ,'-]+\z/i

  def validate_each(record, attribute, value)
    return if value.nil? || value == ''

    record.errors.add(attribute, :invalid_name) unless value.match(REGEX)
  end
end
