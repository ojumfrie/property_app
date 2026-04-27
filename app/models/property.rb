class Property < ApplicationRecord
    # has_many :watchlists
    has_many :watchlists, dependent: :destroy
end
