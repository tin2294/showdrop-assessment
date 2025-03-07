require 'rails_helper'

RSpec.describe "Campaigns Index", type: :feature do
  scenario 'user visits the campaigns index page and is not logged in' do
    visit campaigns_path

    expect(page).to have_button('Log In')

    expect(page).not_to have_button('New Campaign')
  end

  scenario 'user visits the campaigns index page and is logged in' do
    user = User.create!(email: 'test@example.com', password: 'password')

    login_as(user, scope: :user)

    visit campaigns_path

    expect(page).to have_button('New Campaign')

    expect(page).to have_button('Log Out')

    click_button 'New Campaign'

    expect(page).to have_css('#newCampaignModal', visible: :visible)
  end
end
