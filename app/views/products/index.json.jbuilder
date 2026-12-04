json.array! @products do |product|
  json.name product.title
  json.category_name product.category.name
end
