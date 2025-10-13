class AccountTransaction < ApplicationRecord
  belongs_to :company
  belongs_to :reference, polymorphic: true, optional: true

  validates :transaction_type, presence: true
  validates :amount, presence: true, numericality: true
  validates :direction, presence: true, inclusion: { in: %w[debit credit] }
end
