class Project < ApplicationRecord
  has_many :project_participants, dependent: :destroy
  has_many :companies, through: :project_participants
  has_many :invoices, dependent: :destroy

  validates :project_name, presence: true
end
