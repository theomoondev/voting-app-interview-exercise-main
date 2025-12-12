class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :candidate
  validates :user_id, :candidate_id, presence: true
  validates :user, uniqueness: { message: "has already voted" }
end
