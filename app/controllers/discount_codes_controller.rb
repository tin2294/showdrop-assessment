class DiscountCodesController < ApplicationController
  def create
    @campaign = Campaign.find(params[:campaign_id])
    email = params[:email]

    unless valid_email?(email)
      return render json: { error: "Please enter a valid email address." }, status: :unprocessable_entity
    end

    customer = Customer.find_or_create_by(email: email)

    if customer.discount_codes.exists?(campaign_id: @campaign.id)
      return render json: { error: "You have already tried this product!" }, status: :unprocessable_entity
    end

    discount_code = DiscountCode.create!(customer: customer, campaign: @campaign)

    render json: { discount_code: discount_code.code }
  end

  private

  def valid_email?(email)
    email.match?(/\A[^@\s]+@[^@\s]+\.[^@\s]+\z/)
  end
end
