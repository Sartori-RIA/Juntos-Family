class DailyMetric < ApplicationRecord
  validates :metric_on, presence: true
  validates :metric_key, presence: true
  validates :value, numericality: true
  validates :metric_key, uniqueness: { scope: :metric_on }

  scope :for_key, ->(key) { where(metric_key: key) }
  scope :between_days, ->(from, to) { where(metric_on: from..to) }
end
