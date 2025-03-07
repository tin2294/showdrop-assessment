require 'rails_helper'

RSpec.describe CampaignsController, type: :controller do
  describe 'GET #index' do
    it 'returns a successful response' do
      get :index
      expect(response).to have_http_status(:success)
    end

    it 'renders the index template' do
      get :index
      expect(response).to render_template(:index)
    end

    it 'loads all campaigns' do
      campaign1 = Campaign.create!(name: 'Campaign 1')
      campaign2 = Campaign.create!(name: 'Campaign 2')
      
      get :index
      expect(assigns(:campaigns)).to match_array([campaign1, campaign2])
    end
  end
end
