class Rating < ApplicationRecord
  belongs_to :user
  belongs_to :product
  validates :value, presence: true
  validates :value, numericality: { in: 0..5 }, allow_nil: true
  validates :product_id, uniqueness: { scope: :user_id }
  after_commit -> { broadcast_refresh_later_to "products" }
end
