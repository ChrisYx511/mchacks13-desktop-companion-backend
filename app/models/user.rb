class User < ApplicationRecord
  has_many :friendships, foreign_key: :user_id
  has_many :friends, through: :friendships
  
  has_many :sent_friend_requests, foreign_key: :sender_id, class_name: "FriendRequest"
  has_many :received_friend_requests, foreign_key: :recipient_id, class_name: "FriendRequest"
end
