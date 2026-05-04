class UserStocksController < ApplicationController
  def create
    stock = Stock.check_db(params[:ticker])
    if stock.blank?
      stock = Stock.new_lookup(params[:ticker])
      stock.save
    end
    @user_stock = UserStock.create(user: current_user, stock: stock)
    flash.now[:notice] = "Stock #{stock.name} was successfully added to your portfolio"

    # redirect_to my_friends_path
    # redirect_to my_portfolio_path

    respond_to do |format|
      format.html { render partial: 'users/result' }
      # format.json { render json: {"hi": "there"} }
      format.json { render json: current_user.stocks }
    end

    # return json user stock list
  end

  def destroy
    stock = Stock.find(params[:id])
    user_stock = UserStock.where(user_id: current_user.id, stock_id: stock.id).first
    user_stock.destroy
    flash[:notice] = "#{stock.ticker} was successfully removed from portfolio"
    redirect_to my_portfolio_path
  end

end
