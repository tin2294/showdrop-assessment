require 'open-uri'

class CampaignsController < ApplicationController
    before_action :set_campaign, only: %i[edit update destroy]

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


    def update
        respond_to do |format|
            if @campaign.update(campaign_params)
                format.html { redirect_to @campaign, notice: 'Campaign was successfully updated.' }
                format.json { render :show, status: :ok, location: @campaign }
            else
                format.html { render :edit }
                format.json { render json: @campaign.errors, status: :unprocessable_entity }
            end
        end
    end

    def destroy
        @campaign.destroy
        respond_to do |format|
          format.html { redirect_to campaigns_url, notice: 'Campaign was successfully destroyed.' }
          format.json { head :no_content }
        end
    end

    private

    def set_campaign
        @campaign = Campaign.find(params[:id])
    end

    def campaign_params
        params.require(:campaign).permit(:name, :description, :photo)
    end
end
