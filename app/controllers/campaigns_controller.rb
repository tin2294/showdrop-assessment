require 'open-uri'

class CampaignsController < ApplicationController
  before_action :authenticate_user!, only: %i[create]

  def index
    @campaigns = Campaign.all
    @campaign = Campaign.new
  end

  def create
    @campaign = Campaign.new(campaign_params)
    if @campaign.save
      respond_to do |format|
        format.json { render json: { message: "Campaign created successfully!" }, status: :created }
      end
    else
      respond_to do |format|
        format.json { render json: { error: @campaign.errors.full_messages.join(", ") }, status: :unprocessable_entity }
      end
    end
  end  

  private
  def campaign_params
    params.require(:campaign).permit(:name, :description, :photo)
  end
end
