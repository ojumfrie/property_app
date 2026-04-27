class User < ApplicationRecord
    has_secure_password

    # has_many :watchlists
    has_many :watchlists, dependent: :destroy
    has_many :saved_properties, through: :watchlists, source: :property

    validates :email, presence: true, uniqueness: true
    validates :password, length: { minimum: 6 }, if: -> { password.present? }
end
