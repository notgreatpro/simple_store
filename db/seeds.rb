require "csv"

# 1️⃣ Clear out existing data
Product.destroy_all
Category.destroy_all

puts "🧹 Cleared old products and categories."

# 2️⃣ Read the CSV file
csv_file = Rails.root.join("db", "products.csv")
csv_data = File.read(csv_file)

# If your CSV was created by Excel on Windows, uncomment this line instead:
# products = CSV.parse(csv_data, headers: true, encoding: 'iso-8859-1')
products = CSV.parse(csv_data, headers: true)

# 3️⃣ Loop through each row to create categories and products
products.each do |row|
  # Get category name from CSV (column header is 'category')
  category_name = row["category"]

  # Find or create the category
  category = Category.find_or_create_by(name: category_name)

  # Create the product linked to that category
  Product.create!(
    title: row["name"],               # CSV column header is "name"
    description: row["description"],  # CSV column header is "description"
    price: row["price"],              # CSV column header is "price"
    stock_quantity: row["stock quantity"], # CSV column header has a space
    category: category
  )
end

puts "✅ Seeded #{Product.count} products across #{Category.count} categories."
