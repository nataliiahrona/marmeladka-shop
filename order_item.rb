class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :qty, numericality: { greater_than: 0 }

  def line_cents
    qty.to_i * price_cents.to_i
  end
end
