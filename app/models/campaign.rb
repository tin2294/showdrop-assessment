class Campaign < ApplicationRecord
    has_many :discount_codes
    has_many :customers, through: :discount_codes
  
    validates :name, presence: true
end
