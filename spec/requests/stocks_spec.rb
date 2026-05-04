require 'rails_helper'

RSpec.describe "Stocks", type: :request do
  let!(:user) { create(:user) }

  let!(:stock_NVDA) { create(:stock, ticker: "NVDA", name: "NVIDIA") }
  let!(:stock_AAPL) { create(:stock, ticker: "AAPL", name: "Apple Inc") }

  before do
    Rails.application.routes_reloader.execute_unless_loaded
    sign_in user
  end


  describe "GET /stocks" do
    context "HTML request" do
      it "renders successfully" do
        get list_stock_path, as: :html
        expect(response).to have_http_status(:ok)
        expect(response.media_type).to eq("text/html")

        expect(response.body).to include("NVDA")
        expect(response.body).to include("AAPL")
      end
    end

    context "JSON request" do
      it "renders successfully" do
        get list_stock_path, as: :json
        expect(response).to have_http_status(:ok)
        expect(response.media_type).to eq("application/json")

        json = JSON.parse(response.body)
        expect(json.length).to eq(2)

        stocks = json.map { |stock| stock["ticker"] }
        expect(stocks).to include("NVDA", "AAPL")
      end
    end

  end


end
