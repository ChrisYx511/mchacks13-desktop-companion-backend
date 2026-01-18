class CreateFriendship
  class << self
    def call(first_user_id, second_user_id)
      return false if first_user_id == second_user_id

      ActiveRecord::Base.transaction do
        # Create bidirectional friendship records
        Friendship.create!(user_id: first_user_id, friend_id: second_user_id)
        Friendship.create!(user_id: second_user_id, friend_id: first_user_id)
      end
      true
    rescue ActiveRecord::RecordInvalid => e
      Rails.logger.error "Failed to create friendship: #{e.message}"
      false
    end
  end
end

