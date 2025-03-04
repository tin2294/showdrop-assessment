# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing data to avoid duplicates
Campaign.destroy_all 

Campaign.create!([
  { name: "Doritos Nacho Cheese", description: "Crunchy, cheesy, and full of flavor!", photo: "https://i5.walmartimages.com/seo/Doritos-Tortilla-Chips-Nacho-Cheese-Flavored-Snack-Chips-2-75-oz-Bag_c6a6c39d-c8b5-4478-beba-35e7f14e8171.26c8df2fae95aeb86bc07a3c81489399.jpeg" },
  { name: "Oreo Cookies", description: "Chocolate wafers with a creamy vanilla filling.", photo: "https://i5.walmartimages.com/asr/6eb0098c-bc40-42e6-b7de-d1eabcaf1e15.2d99213044dc76346c7d75fed7d49fc4.jpeg?odnHeight=768&odnWidth=768&odnBg=FFFFFF" },
  { name: "Haribo Gummy Bears", description: "A mix of fruity, chewy, and fun gummy bears!", photo: "https://m.media-amazon.com/images/I/71Oc-Vt-ukL.jpg" },
  { name: "Lays Classic Chips", description: "Crispy and lightly salted potato chips.", photo: "https://i5.walmartimages.com/seo/Lay-s-Classic-Potato-Chips-8-oz-Bag_f1852517-59f2-467f-b176-3ea1f2b098ae.a06a239111071c1595ab75cf3bf2323f.jpeg" },
  { name: "KitKat", description: "Crispy wafer covered in smooth milk chocolate.", photo: "https://i5.walmartimages.com/asr/bff7ddec-e78f-4f91-91c9-b7108bbbf7df.e3d00ef710d79915a24cf1ddd977ea5c.jpeg" },
  { name: "Reese’s Peanut Butter Cups", description: "Perfect balance of chocolate and peanut butter.", photo: "https://shop.hersheys.com/dw/image/v2/BCVS_PRD/on/demandware.static/-/Sites-master-us/default/dw39e0173e/images/hi-res/034000430543_1.jpg?sw=700&sh=700&sm=fit" },
  { name: "Takis Fuego", description: "Hot chili pepper and lime rolled tortilla chips.", photo: "https://i5.walmartimages.com/asr/4f460b6c-e2b3-4814-9d96-68b772c03663.6fbb8fe92fb865689b436a8866033a38.jpeg" }
])

puts "Seeded #{Campaign.count} snack campaigns!"
