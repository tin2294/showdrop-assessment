class ChangePhotoToStringInCampaigns < ActiveRecord::Migration[8.0]
  def change
    remove_column :campaigns, :photo
    add_column :campaigns, :photo, :string
  end
end
