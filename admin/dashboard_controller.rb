# frozen_string_literal: true

class Admin::DashboardController < Admin::BaseController
  def index
    @new_support = SupportRequest.new_request.recent.limit(10)
    @products_count = Product.count
    @orders_count = Order.count
  end
end
