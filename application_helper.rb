# frozen_string_literal: true

module ApplicationHelper
  def format_uah(cents)
    format("%.2f ₴", cents.to_i / 100.0)
  end
end
