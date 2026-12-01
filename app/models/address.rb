class Address < ApplicationRecord
  belongs_to :user
  validates :state, :city, :pincode, presence: true
end
