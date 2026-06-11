# frozen_string_literal: true

class AddPostDrawDeclinedAtToParticipants < ActiveRecord::Migration[8.1]
  def change
    add_column :participants, :post_draw_declined_at, :datetime
    add_index :participants, :post_draw_declined_at
  end
end
