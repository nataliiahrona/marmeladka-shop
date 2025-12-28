class ProductsController < ApplicationController
  def index
    @q = params[:q].to_s.strip
    scope = Product.includes(:category)
                   .order(Arel.sql("CASE WHEN stock > 0 THEN 0 ELSE 1 END"), created_at: :desc)

    scope = scope.where("products.name ILIKE ?", "%#{@q}%") if @q.present?
    scope = scope.where(category_id: params[:category_id]) if params[:category_id].present?

    @categories = Category.order(:name)
    @products = scope.page(params[:page]).per(12)
  end


  def show
    @product = Product.find(params[:id])

    @related = Product
                 .where(category_id: @product.category_id)
                 .where.not(id: @product.id)
                 .order(Arel.sql("RANDOM()"))
                 .limit(6)

    @also = Product
              .where.not(id: @product.id)
              .order(Arel.sql("RANDOM()"))
              .limit(3)
  end

end
