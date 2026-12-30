module Forms
  class HelpRequest < Base
    include ActiveModel::Validations::Callbacks

    attribute :name, :string
    attribute :email, :string
    attribute :description, :string

    before_validation { self.email = email&.strip }

    validates :name, :email, :description, presence: true
    validates :name, length: { maximum: 99 }
    validates :email, format: { with: Contact::EMAIL_REGEX, allow_blank: true }, length: { maximum: 99 }
    validates :description, length: { maximum: 2000 }
  end
end
