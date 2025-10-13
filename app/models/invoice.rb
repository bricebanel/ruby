class Invoice < ApplicationRecord
  belongs_to :company
  belongs_to :project
  has_many :factoring_operations, dependent: :destroy

  validates :invoice_number, presence: true, uniqueness: true
  validates :invoice_date, presence: true
end
