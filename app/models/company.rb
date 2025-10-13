class Company < ApplicationRecord
  has_many :project_participants, dependent: :destroy
  has_many :projects, through: :project_participants
  has_many :invoices, dependent: :destroy
  has_many :factoring_operations, dependent: :destroy
  has_many :retention_guarantees, dependent: :destroy
  has_many :account_transactions, dependent: :destroy

  validates :company_name, presence: true
  validates :siret, uniqueness: true, allow_nil: true
end
