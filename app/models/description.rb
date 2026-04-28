class Description < ApplicationRecord
  belongs_to :describable,
             polymorphic: true

  validates :locale, presence: true
  validates :content, presence: true

  validates :locale,
            uniqueness: {
              scope: [:describable_type, :describable_id]
            }
end
