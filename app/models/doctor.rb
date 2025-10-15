class Doctor < ApplicationRecord
  validates :first_name, :last_name, :specialty, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
end
