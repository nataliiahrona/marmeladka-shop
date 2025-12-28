# frozen_string_literal: true

class SubscriptionsController < ApplicationController
  def create
    @subscription = Subscription.new(subscription_params)

    if @subscription.save
      redirect_back fallback_location: root_path,
                    notice: "Дякуємо! Заявку прийнято ✅"
    else
      redirect_back fallback_location: root_path,
                    alert: @subscription.errors.full_messages.first || "Помилка 😕"
    end
  end

  private

  def subscription_params
    params.require(:subscription).permit(:email, :name, :phone, :message)
  end
end
