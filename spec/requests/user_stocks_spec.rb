require 'rails_helper'

RSpec.describe "UserStocks", type: :request do
  let!(:user) { create(:user) }
  let!(:stock_NVDA) { create(:stock, ticker: "Jubwn", name: "NVIDIA" ) }
  let!(:stock_AAPL) { build(:stock, ticker: "AAPL", name: "Apple Inc" ) }

  before do
    # bypass user authentication
    Rails.application.routes_reloader.execute_unless_loaded
    sign_in user

    # loads web mock stub api responses
    stub_stock_api(ticker: "NVDA")
  end


  describe "POST /create" do
    context "calls the model class and" do
      it "checks db for existing stock record" do
        expect(Stock).to receive(:check_db).with("NVDA").and_return(stock_NVDA)
        post user_stocks_path, params: { ticker: "NVDA" }, headers: {}
      end

      it "sends a get request for new data if stock not in db already" do
        expect(Stock).to receive(:new_lookup).with("NVDA").and_call_original
        post user_stocks_path, params: { ticker: "NVDA" }, headers: {}
      end
    end

    context "after fetching stock data" do
      it "makes a new stock record if not in the db already" do
        post user_stocks_path, params: { ticker: "NVDA" }, headers: {}
        stock = Stock.last
        expect(stock).to be_present
        expect(stock.ticker).to eq("NVDA")
      end

      it "does not make a new stock record if it is already in the db" do
        stock = Stock.create(ticker: "NVDA", name: "NVIDIA", last_price: 0)
        expect  { post user_stocks_path, params: { ticker: "NVDA" }, headers: {} }.not_to change(Stock, :count)
        # expect(Stock.count).to eq(1)
        expect(Stock.last.id).to eq(stock.id)
      end

      it "makes a new UserStock record" do
        post user_stocks_path, params: { ticker: "NVDA" }, headers: {}
        user_stock = UserStock.last
        expect(user_stock).to be_present
        expect(user_stock.user).to eq(user)
        expect(user_stock.stock.ticker).to eq("NVDA")
      end
    end

    context "when responding to client" do
      it "responds with json when json is requested" do
        post user_stocks_path, params: { ticker: "NVDA" }, as: :json
        expect(response).to have_http_status(:ok)
        expect(response.media_type).to eq("application/json")
        json = JSON.parse(response.body)
        expect(json).to be_an(Array)
      end

      it "responds with html when html is requested" do
        post user_stocks_path, params: { ticker: "NVDA" }, as: :html
        expect(response.media_type).to eq("text/html")
      end
    end


  end
end
