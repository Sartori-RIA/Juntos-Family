# frozen_string_literal: true

class AdminMailerPreview < ActionMailer::Preview
  def dau_drop_alert
    AdminMailer.dau_drop_alert(
      to: preview_admin_email,
      current: 12,
      baseline: 28,
      day: Date.current
    )
  end

  private

  def preview_admin_email
    User.where(admin: true).pick(:email) || "admin@example.com"
  end
end
