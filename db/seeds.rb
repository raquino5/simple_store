require "faker"
require "csv"
# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

Product.destroy_all
Category.destroy_all

csv_file_path = Rails.root.join('db', 'products.csv')

if File.exist?(csv_file_path)
  # Load products from CSV
  CSV.foreach(csv_file_path, headers: true) do |row|
    category_name = row['category'] || "Miscellaneous"
    category = Category.find_or_create_by(name: category_name)

    Product.create!(
      title: row['title'] || Faker::Commerce.product_name,
      description: row['description'] || Faker::Lorem.paragraph,
      price: row['price'] || Faker::Commerce.price(range: 5..500.0),
      stock_quantity: row['stock_quantity'] || Faker::Number.between(from: 1, to: 100),
      category: category
    )
  end
else
  # Fallback: generate 676 random products with Faker
  categories = %w[Electronics Furniture Kitchen Clothing Toys Sports Miscellaneous]
  categories.map! { |name| Category.find_or_create_by(name: name) }

  676.times do
    Product.create!(
      title: Faker::Commerce.product_name,
      description: Faker::Lorem.paragraph,
      price: Faker::Commerce.price(range: 5..500.0),
      stock_quantity: Faker::Number.between(from: 1, to: 100),
      category: categories.sample
    )
  end
end
