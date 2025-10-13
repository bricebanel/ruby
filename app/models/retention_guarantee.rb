class RetentionGuarantee < ApplicationRecord
  belongs_to :project_participant
  belongs_to :company

  validates :guarantee_amount, presence: true, numericality: { greater_than: 0 }
  validates :guarantee_type, presence: true
end
