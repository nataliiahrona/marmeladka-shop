# app/controllers/support_requests_controller.rb
class SupportRequestsController < ApplicationController
  def create
    sr = SupportRequest.new(support_request_params)
    sr.status = :new_request if sr.status.blank?

    if sr.save
      redirect_back fallback_location: root_path, notice: "Запит відправлено ✅ Ми скоро відповімо."
    else
      redirect_back fallback_location: root_path, alert: sr.errors.full_messages.first || "Помилка ❌"
    end
  end

  private

  def support_request_params
    params.require(:support_request).permit(:kind, :name, :contact, :message)
  end
end
