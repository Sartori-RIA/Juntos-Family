# frozen_string_literal: true

class UserMailerPreview < ActionMailer::Preview
  def welcome
    UserMailer.welcome(preview_user)
  end

  private

  def preview_user
    User.order(:id).first || raise("No users in database — run seeds or create one for mailer previews")
  end
end
