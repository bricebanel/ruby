class ProjectParticipant < ApplicationRecord
  belongs_to :project
  belongs_to :company
  has_many :retention_guarantees, dependent: :destroy

  validates :role, presence: true
end
