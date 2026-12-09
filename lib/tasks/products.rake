desc "Assign the first category to every product that has none"
task port_legacy_products: :environment do
  category = Category.order(:id).first or abort("No categories found. Create one first.")

  Product.transaction do
    count = Product.where(category_id: nil).update_all(category_id: category.id)
    category.recalculate_products_count
    category.parent&.recalculate_products_count
    puts "Assigned #{count} products to #{category.name}"
  end
end
