class Candidate < ApplicationRecord
  has_many :votes, dependent: :destroy
  validates :name, presence: true, uniqueness: { message: "has already been written in" } # regex for valid names could be added here too
end
