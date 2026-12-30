module Forms
  class Dependent < Base
    include ActiveModel::Validations::Callbacks

    MAXIMUM_CHILDREN = 50
    AGE_BANDS = %w[one two].freeze

    attribute :children, :boolean
    attribute :children_number, :strict_integer
    attribute :children_age_band, :hash_value, default: -> { {} }
    attribute :children_bands, :string_array, default: -> { [] }

    validates :children_number, numericality: { less_than_or_equal_to: MAXIMUM_CHILDREN, greater_than: -1 }
    validate :validate_children_values, if: -> { children_number.to_i.between?(1, MAXIMUM_CHILDREN) }

    before_validation :reset_children_fields
    before_validation :prepare_children_fields

    # The number may be invalid when the page is shown again, so it is never used for a loop as it is.
    def age_boxes
      children_number.to_i.clamp(1, MAXIMUM_CHILDREN)
    end

    private

    def export_params
      {
        children: children_number,
        children_age_band: children_age_band
      }
    end

    def prepare_children_fields
      return unless children || children_number
      return unless ucd_scheme?

      self.children_bands = children_bands.first(age_boxes)
      totals = children_bands.tally
      self.children_age_band = { one: totals.fetch('one', 0), two: totals.fetch('two', 0) }
      self.children_age_band = { one: nil, two: nil } if children_number.to_i.zero?
    end

    def reset_children_fields
      return if children || children_number

      self.children_number = nil
      self.children_age_band = nil
    end

    def validate_children_values
      return unless ucd_scheme?

      children_number.times do |index|
        next if AGE_BANDS.include?(children_bands[index])

        errors.add("children_bands[#{index}]", blank_error_message)
      end
    end

    def ucd_scheme?
      calculation_scheme == Rails.configuration.ucd_schema.to_s
    end

    def blank_error_message
      I18n.t('activemodel.errors.models.forms/dependent.attributes.children_bands.blank')
    end
  end
end
