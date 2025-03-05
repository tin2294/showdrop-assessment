class DiscountCode < ApplicationRecord
  belongs_to :campaign
  belongs_to :customer

  validates :code, presence: true, uniqueness: true
  validates :customer, uniqueness: {scope: :campaign}

  before_validation :generate_unique_code, on: :create

  private

  def generate_unique_code
    # byebug
    self.code ||= loop do
      random_code = SecureRandom.hex(5).upcase
      break random_code unless DiscountCode.exists?(code: random_code)
    end
  end
end
