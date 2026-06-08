class AddInviteTokenToParticipants < ActiveRecord::Migration[8.1]
  def up
    add_column :participants, :invite_token, :string
    Participant.reset_column_information

    Participant.find_each do |participant|
      participant.update_column(:invite_token, SecureRandom.urlsafe_base64(24))
    end

    change_column_null :participants, :invite_token, false
    add_index :participants, :invite_token, unique: true
  end

  def down
    remove_index :participants, :invite_token
    remove_column :participants, :invite_token
  end
end
