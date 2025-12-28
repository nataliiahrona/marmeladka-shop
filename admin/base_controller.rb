class Admin::BaseController < ApplicationController
  layout "admin"

  # Якщо хочеш простий захист без гемів:
  # before_action :http_basic_auth
  http_basic_authenticate_with name: "admin", password: "admin", if: -> { Rails.env.development? }
  private

  def http_basic_auth
    user = ENV.fetch("ADMIN_USER", "admin")
    pass = ENV.fetch("ADMIN_PASS", "admin")
    authenticate_or_request_with_http_basic { |u, p| u == user && p == pass }
  end
end
