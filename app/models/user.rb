class User < ApplicationRecord
  has_secure_password

  enum :gender, {
    male: 0,
    female: 1,
    diverse: 2
  }

  validates :email,
            presence: true,
            uniqueness: true
end
