class RemoveFriendship
  class << self
    def call(first_user_id, second_user_id)
      return false if first_user_id == second_user_id

      ActiveRecord::Base.transaction do
        # Create bidirectional friendship records
        Friendship.where(user: first_user_id, friend: second_user_id).destroy_all
        Friendship.where(user: second_user_id, friend: first_user_id).destroy_all
      end
      true
    rescue ActiveRecord::RecordInvalid => e
      Rails.logger.error "Failed to create friendship: #{e.message}"
      false
    end
  end
end
