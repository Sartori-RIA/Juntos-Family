class Event < ApplicationRecord
  belongs_to :user

  has_many :participants, dependent: :destroy

  has_one_attached :cover

  validates :title, presence: true
  validates :event_on, presence: true
end
