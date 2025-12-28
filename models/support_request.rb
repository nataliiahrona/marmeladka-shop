# app/models/support_request.rb
class SupportRequest < ApplicationRecord
  scope :recent, -> { order(created_at: :desc) }
  enum :kind, {
    question: 0,
    b2b: 1
  }, prefix: true

  enum :status, {
    new_request: 0,
    processed: 1
  }, prefix: true

  validates :name, :contact, :message, presence: true
end
