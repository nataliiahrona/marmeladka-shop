# frozen_string_literal: true

class Admin::SubscriptionsController < Admin::BaseController
  before_action :set_subscription, only: %i[show update destroy]

  def index
    @q = params[:q].to_s.strip
    @status = params[:status].to_s.strip

    scope = Subscription.order(created_at: :desc)
    scope = scope.where("email ILIKE ? OR name ILIKE ? OR phone ILIKE ?", "%#{@q}%", "%#{@q}%", "%#{@q}%") if @q.present?
    scope = scope.where(status: Subscription.statuses[@status]) if @status.present? && Subscription.statuses.key?(@status)

    @subscriptions = scope
  end

  def show
  end

  def update
    # оновлюємо статус
    if params[:subscription] && params[:subscription][:status].present?
      @subscription.update(status: params[:subscription][:status])
    end
    redirect_to admin_subscription_path(@subscription), notice: "Оновлено ✅"
  end

  def destroy
    @subscription.destroy
    redirect_to admin_subscriptions_path, notice: "Видалено 🗑️"
  end

  private

  def set_subscription
    @subscription = Subscription.find(params[:id])
  end
end
