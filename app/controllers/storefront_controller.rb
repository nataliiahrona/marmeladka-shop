class StorefrontController < ApplicationController
  def home
    @featured = Product.where(featured: true).order(created_at: :desc).limit(6)
    @newest   = Product.order(created_at: :desc).limit(12)
    @categories = Category.order(:name).limit(8)
  end
end
