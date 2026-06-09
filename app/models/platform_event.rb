class PlatformEvent < ApplicationRecord
  belongs_to :user, optional: true

  validates :name, presence: true
  validates :occurred_at, presence: true

  scope :on_day, ->(day) { where(occurred_at: day.all_day) }
  scope :named, ->(name) { where(name: name) }
end
