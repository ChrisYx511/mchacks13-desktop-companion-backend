class AcceptFriendRequest
  class << self
    def call(friend_request:)
      ActiveRecord::Base.transaction do
        raise ActiveRecord::Rollback unless CreateFriendship.call(friend_request.sender_id, friend_request.recipient_id)
        friend_request.destroy!
      end
    end
  end
end

