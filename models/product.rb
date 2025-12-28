class Category < ApplicationRecord
  has_many :products, dependent: :restrict_with_error

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
end



class Product < ApplicationRecord
  belongs_to :category

  validates :name, :price_cents, presence: true
  validates :price_cents, numericality: { greater_than: 0 }
  validates :stock, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  scope :in_stock, -> { where("stock > 0") }

  def in_stock?
    stock.to_i > 0
  end
end
