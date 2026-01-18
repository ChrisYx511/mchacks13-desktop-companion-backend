class UsersController < ApplicationController
  before_action :set_user, only: %i[ show update destroy friends remove_friend update_status ]

  # GET /users
  def index
    @users = User.all

    render json: @users
  end

  # GET /users/1
  def show
    render json: @user
  end

  # POST /users
  def create
    @user = User.new(user_params)

    if @user.save
      render json: @user, status: :created, location: @user
    else
      render json: @user.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /users/1
  def update
    if @user.update(user_params)
      render json: @user
    else
      render json: @user.errors, status: :unprocessable_content
    end
  end

  # DELETE /users/1
  def destroy
    @user.destroy!
  end

  # GET /users/:id/friends
  def friends
    render json: @user.friends
  end

  # DELETE /user/:id/friends/:friend_id
  def remove_friend
    if RemoveFriendship.call(@user.id, params.expect(:friend_id))
      render json: { message: "Friend removed successfully" }, status: :ok
    else
      render json: { error: "Failed to remove friend" }, status: :unprocessable_entity
    end
  end

  def update_status
    status_update = params.expect(status_update: [ :window_description, :screenshot_base64 ])
    status = ActivityAnalyzer.call(window_description: status_update[:window_description], screenshot_base64: status_update[:screenshot_base64])
    @user.update!(status: status)
    render json: @user, status: :ok
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.expect(user: [ :uid ])
    end
end
