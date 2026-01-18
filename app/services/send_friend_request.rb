class SendFriendRequest
  class << self
    def call(sender:, receiver:)
      return false if sender == receiver
      return false if Friendship.exists?(user_id: sender, friend_id: receiver) || Friendship.exists?(user: receiver, friend: sender)
      return false if FriendRequest.exists?(sender_id: sender, recipient_id: receiver)

      FriendRequest.create(sender_id: sender, recipient_id: receiver)
    end
  end
end 
