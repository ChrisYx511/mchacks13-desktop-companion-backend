class AddFriendshipRelationship < ActiveRecord::Migration[8.1]
  def change
    create_table :friendships do |t|
      t.integer :user_id, null: false
      t.index [:user_id], name: "index_friendships_on_user_id"
      t.integer :friend_id
    end
  end
end
