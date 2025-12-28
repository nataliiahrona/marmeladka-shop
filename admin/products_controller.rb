class Admin::ProductsController < Admin::BaseController
  before_action :set_product, only: %i[show edit update destroy]

  def index
    @q = params[:q].to_s.strip
    scope = ::Product.includes(:category).order(created_at: :desc)

    scope = scope.where("products.name ILIKE ?", "%#{@q}%") if @q.present?
    scope = scope.where(category_id: params[:category_id]) if params[:category_id].present?

    @products = scope
    @categories = ::Category.order(:name)
  end

  def new
    @product = ::Product.new
    @categories = ::Category.order(:name)
  end

  def create
    @product = ::Product.new(product_params)
    if @product.save
      redirect_to admin_products_path, notice: "Товар створено ✅"
    else
      @categories = ::Category.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = ::Category.order(:name)
  end

  def update
    if @product.update(product_params)
      redirect_to admin_products_path, notice: "Товар оновлено ✅"
    else
      @categories = ::Category.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to admin_products_path, notice: "Товар видалено 🗑️"
  end

  private

  def set_product
    @product = ::Product.find(params[:id])
  end

  def product_params
    params.require(:product).permit(
      :category_id, :name, :slug, :price_cents, :stock, :description, :image_url, :featured
    )
  end
end
