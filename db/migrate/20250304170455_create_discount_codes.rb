class CreateDiscountCodes < ActiveRecord::Migration[8.0]
  def change
    create_table :discount_codes do |t|
      t.string :code, null: false
      t.references :campaign, null: false, foreign_key: true
      t.references :customer, null: false, foreign_key: true
      t.index [:campaign_id, :customer_id], unique: true
      t.index :code, unique: true

      t.timestamps
    end
  end
end
