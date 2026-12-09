module ProductsHelper
  def category_options
    Category.where(parent_id: nil).includes(:sub_categories).order(:name).flat_map do |root|
      [ [ root.name, root.id ] ] + root.sub_categories.sort_by(&:name).map { |sub| [ "#{root.name} > #{sub.name}", sub.id ] }
    end
  end
end
