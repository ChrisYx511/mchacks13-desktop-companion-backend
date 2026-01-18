class FriendRequestsController < ApplicationController
  before_action :set_user
  # GET /users/:user_id/requests/
  def index
    hash = {
      sent_friend_requests: @user.sent_friend_requests,
      received_friend_requests: @user.received_friend_requests
    }
    render json: hash
  end

  # GET /users/:user_id/requests/:id
  def show
    @friend_request = @user.received_friend_requests.find(params.expect(:id))
    @friend_request ||= @user.sent_friend_requests.find(params.expect(:id))
    render json: @fiend_request
  end

  # POST /users/:user_id/requests
  def create
    if SendFriendRequest.call(sender: @user.id, receiver: params.expect(friend_request: [ :recipient_id ])[:recipient_id])
      render json: @user, status: :created
    else
      render json: { error: "Failed to send friend request" }, status: :unprocessable_entity
    end
  end

  def accept
    @friend_request = @user.received_friend_requests.find(params.expect(:id))
    if @friend_request && AcceptFriendRequest.call(friend_request: @friend_request)
      render json: { message: "Friend request accepted" }, status: :ok
    else
      render json: { error: "Failed to accept friend request" }, status: :unprocessable_entity
    end
  end

  def reject
    @friend_request = @user.received_friend_requests.find(params.expect(:id))
    if @friend_request && RejectFriendRequest.call(friend_request: @friend_request)
      render json: { message: "Friend request rejected" }, status: :ok
    else
      render json: { error: "Failed to reject friend request" }, status: :unprocessable_entity
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:user_id))
    end
end
