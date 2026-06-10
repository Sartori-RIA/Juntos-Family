# frozen_string_literal: true

class DeviseMailerPreview < ActionMailer::Preview
  def reset_password_instructions
    Devise::Mailer.reset_password_instructions(preview_user, "preview-reset-token")
  end

  def password_change
    Devise::Mailer.password_change(preview_user)
  end

  def email_changed
    Devise::Mailer.email_changed(preview_user)
  end

  def confirmation_instructions
    Devise::Mailer.confirmation_instructions(preview_user, "preview-confirmation-token")
  end

  def unlock_instructions
    Devise::Mailer.unlock_instructions(preview_user, "preview-unlock-token")
  end

  private

  def preview_user
    User.order(:id).first || raise("No users in database — run seeds or create one for mailer previews")
  end
end
