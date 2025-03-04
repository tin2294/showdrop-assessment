class Customer < ApplicationRecord
    has_many :discount_codes
    has_many :campaigns, through: :discount_codes

    validates :email, presence: true, uniqueness: true
end
