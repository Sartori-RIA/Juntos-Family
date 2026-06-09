Rails.application.config.after_initialize do
  Warden::Manager.after_authentication do |user, _auth, _opts|
    Participant.link_orphaned_to_user!(user)
  end
end
