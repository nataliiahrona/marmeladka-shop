class Admin::SupportRequestsController < Admin::BaseController
  def index
    @status = params[:status].presence
    scope = SupportRequest.recent
    scope = scope.where(status: SupportRequest.statuses[@status]) if @status.present? && SupportRequest.statuses.key?(@status)
    @support_requests = scope.page(params[:page]).per(20) rescue scope # якщо kaminari є — буде пагінація
  end

  def show
    @support_request = SupportRequest.find(params[:id])
  end

  def update
    @support_request = SupportRequest.find(params[:id])
    if @support_request.update(status: params[:support_request][:status])
      redirect_to admin_support_request_path(@support_request), notice: "Статус оновлено ✅"
    else
      redirect_to admin_support_request_path(@support_request), alert: "Не вдалося оновити статус"
    end
  end

  def destroy
    SupportRequest.find(params[:id]).destroy
    redirect_to admin_support_requests_path, notice: "Видалено 🗑️"
  end
end
