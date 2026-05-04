class StocksController < ApplicationController
  def search_stocks
    if params[:stock].present? && (@stocks = Stock.search_db(params[:stock]))
      # search stocks
      respond_with_stocks_list
    else
      # @stocks = Stock.paginate(page: params[:page], per_page: 5)
      @stocks = Stock.all
      respond_with_stocks_list
    end
  end

  def list_stock
    # @stocks = Stock.paginate(page: params[:page], per_page: 5)
    @stocks = Stock.all
    respond_to do |format|
      format.html
      format.json { render json: @stocks }
    end
  end


  def search
    if params[:stock].present?
      @stock = Stock.new_lookup(params[:stock])
      unless @stock.name
        @stock = nil
      end

      if @stock
        respond_to do |format|
          format.html { render partial: 'users/result' }
        end
      else
        respond_to do |format|
          flash.now[:alert] = "Please enter a valid symbol to search"
          format.html { render partial: 'users/result' }
        end
      end
    else
      respond_to do |format|
        flash.now[:alert] = "Please enter a symbol to search"
        format.html { render partial: 'users/result' }
      end
    end
  end


  private

  def respond_with_stocks_list
    respond_to do |format|
      format.html { render partial: 'stocks/result' }
      format.json { render json: @stocks }
    end
  end

end