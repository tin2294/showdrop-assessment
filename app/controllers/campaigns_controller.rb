class CampaignsController < ApplicationController
    before_action :set_campaign, only: %i[show edit update destroy]

    def index
        @campaigns = Campaign.all
    end

    def show
        
    end

    def new
        @campaign = Campaign.new
    end

    def create
        @campaign = Campaign.new(campaign_params)

        respond_to do |format|
            if @campaign.save
                format.html { redirect_to @campaign, notice: 'Campaign was successfully created.' }
                format.json {render :show, status: :created, location: @campaign }
            else
                format.html { render :new }
                format.json { render json: @campaign.errors, status: :unprocessable_entity }
            end
        end
    end

    def edit
        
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
