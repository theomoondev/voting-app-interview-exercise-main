class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :candidate, counter_cache: true # automatically updates votes_count in Candidate whenever an associated record is created
  validates :user_id, :candidate_id, presence: true
  validates :user, uniqueness: { message: "has already voted" }
end
