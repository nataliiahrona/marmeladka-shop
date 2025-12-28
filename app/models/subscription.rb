class Subscription < ApplicationRecord
  enum :status, { new_lead: 0, contacted: 1, archived: 2 }

  validates :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
