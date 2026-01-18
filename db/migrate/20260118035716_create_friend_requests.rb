class CreateFriendRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :friend_requests do |t|
      t.integer :sender_id
      t.integer :recipient_id

      t.timestamps
    end
    add_index :friend_requests, :sender_id
    add_index :friend_requests, :recipient_id
  end
end
