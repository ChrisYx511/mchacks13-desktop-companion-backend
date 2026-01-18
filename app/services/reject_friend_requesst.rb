class RejectFriendRequest
  class << self
    def call(friend_request:)
      ActiveRecord::Base.transaction do
        friend_request.destroy!
      end
    end
  end
end
