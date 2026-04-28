class Category < ApplicationRecord
  belongs_to :parent,
             class_name: "Category",
             optional: true

  has_many :children,
           class_name: "Category",
           foreign_key: :parent_id,
           dependent: :destroy

  has_many :category_contents,
           dependent: :destroy

  has_many :descriptions,
           as: :describable,
           dependent: :destroy
end
