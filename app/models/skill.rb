class Skill < ApplicationRecord
  belongs_to :user

  CATEGORIES = ["برمجة", "تصميم", "لغات", "تسويق", "أخرى"].freeze
  SKILL_TYPES = ["offer", "request"].freeze

  validates :title, presence: true
  validates :category, inclusion: { in: CATEGORIES }
  validates :skill_type, inclusion: { in: SKILL_TYPES }
end