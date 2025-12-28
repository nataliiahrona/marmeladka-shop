# frozen_string_literal: true

class CartsController < ApplicationController
  def show
    @items = cart_items
    @total_cents = @items.sum(&:line_cents)
  end

  def add
    p = Product.find(params[:product_id])
    return redirect_to(product_path(p), alert: "Цього товару вже немає в наявності 😕") unless p.in_stock?

    pid = p.id.to_s
    cart[pid] = (cart[pid].to_i + 1)
    save_cart
    redirect_to cart_path, notice: "Додано в кошик ✅"
  end

  def set_qty
    pid = params[:product_id].to_s
    qty = params[:qty].to_i
    qty = 1 if qty < 1
    cart[pid] = qty
    save_cart
    redirect_to cart_path, notice: "Кількість оновлено ✅"
  end

  def remove
    cart.delete(params[:product_id].to_s)
    save_cart
    redirect_to cart_path, notice: "Прибрано з кошика 🗑️"
  end

  def clear
    session[:cart] = {}
    redirect_to cart_path, notice: "Кошик очищено"
  end

  private

  def cart
    session[:cart] ||= {}
  end

  def save_cart
    session[:cart] = cart
  end

  def cart_items
    products = Product.where(id: cart.keys)
    products.map do |p|
      qty = cart[p.id.to_s].to_i
      OpenStruct.new(product: p, qty: qty, line_cents: qty * p.price_cents)
    end
  end
end
