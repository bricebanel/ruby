class FactoringOperation < ApplicationRecord
  belongs_to :invoice
  belongs_to :company

  validates :request_date, presence: true
  validates :invoice_amount, presence: true, numericality: { greater_than: 0 }
  validates :advance_rate, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 100 }
end
