require "faker"
require "csv"
# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

Product.destroy_all
Category.destroy_all

csv_file = Rails.root.join('db/products.csv')
csv_data = File.read(csv_file)

products = CSV.parse(csv_data, headers: true)

products.each do |row|
  # Skip row if required fields are missing
  next if row['name'].blank?
  # Use category from CSV or fallback
  category_name = row['category'].presence || Faker::Commerce.department
  category = Category.find_or_create_by(name: category_name)

  # Create product linked to category
  Product.create!(
    title: row['name'],
    description: row['description'].presence || Faker::Lorem.sentence,
    price: row['price'].to_f > 0 ? row['price'].to_f : Faker::Commerce.price(range: 5.0..100.0),
    stock_quantity: row['stock quantity'].to_i > 0 ? row['stock quantity'].to_i : rand(1..50),
    category: category
  )
end
