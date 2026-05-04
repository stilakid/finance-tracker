class UsersController < ApplicationController
  def index
    @users = User.all
    respond_to do |format|
      format.html
      format.json { render json: @users }
    end
  end


  def my_portfolio
    @user = current_user
    @tracked_stocks = current_user.stocks
  end

  def my_friends
    @friends = current_user.friends
  end

  def show
    @user = User.find(params[:id])
    @tracked_stocks = @user.stocks

    respond_to do |format|
      format.html
      format.json do
        render json: @user.as_json(
          only: [ :id, :email, :first_name, :last_name ],
          include: {
            stocks: { only: [ :ticker, :name, :last_price ] }
          }
        )
      end
    end

  rescue ActiveRecord::RecordNotFound
    respond_to do |format|
      format.html { redirect_to user_not_found_path }
      format.json { render json: { error: "User not found" }, status: :not_found }
    end
  end

  def user_not_found
  end

  def search
    if params[:friend].present?
      @friends = User.search(params[:friend])
      @friends = current_user.except_current_user(@friends)
      if @friends
        respond_to do |format|
          format.html { render partial: "users/friend_result" }
        end
      else
        respond_to do |format|
          flash.now[:alert] = "Couldn't find user"
          format.html { render partial: "users/friend_result" }
        end
      end
    else
      respond_to do |format|
        flash.now[:alert] = "Please enter a friend name or email to search"
        format.html { render partial: "users/friend_result" }
      end
    end
  end
end
