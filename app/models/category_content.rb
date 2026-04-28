class CategoryContent < ApplicationRecord
  belongs_to :category

  has_many :descriptions,
           as: :describable,
           dependent: :destroy
end
