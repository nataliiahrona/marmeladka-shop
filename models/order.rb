class Order < ApplicationRecord
  has_many :order_items, dependent: :destroy

  enum status: { new_order: 0, paid: 1, shipped: 2, canceled: 3 }

  validates :customer_name, :phone, :address, presence: true

  def total_uah
    (total_cents.to_i / 100.0).round(2)
  end
end
