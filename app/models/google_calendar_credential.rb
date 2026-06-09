# frozen_string_literal: true

class GoogleCalendarCredential < ApplicationRecord
  belongs_to :user

  encrypts :access_token, :refresh_token

  validates :access_token, presence: true

  def expired?
    expires_at.blank? || expires_at <= 5.minutes.from_now
  end
end
