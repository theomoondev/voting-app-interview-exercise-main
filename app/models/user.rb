class User < ApplicationRecord
  has_one :votes, dependent: :destroy
  validates :email, presence: true, uniqueness: true # regex for valid email could be added here too
  validates :zip_code, presence: true # regex for valid zip code could be added here too
  end
end
