class Stock < ApplicationRecord
  has_many :user_stocks
  has_many :users, through: :user_stocks

  validates :name, :ticker, presence: true

  def self.new_lookup(ticker_symbol)
    FinnhubRuby.configure do |config|
      config.api_key['api_key'] = Rails.application.credentials.finnhub_client[:api_key]
    end

    client = FinnhubRuby::DefaultApi.new(api_key: Rails.application.credentials.finnhub_client[:api_key])

    begin
      new(ticker: ticker_symbol, name: client.company_profile2({symbol: ticker_symbol})["name"], last_price: client.quote(ticker_symbol)["c"].to_f)
    rescue => exception
      return nil
    end
  end

  #
  # def self.new_lookup(ticker_symbol)
  #   client = IEX::Api::Client.new(publishable_token: Rails.application.credentials.iex_client[:sandbox_api_key],
  #                                 endpoint: 'https://sandbox.iexapis.com/v1')
  #   begin
  #     new(ticker: ticker_symbol, name: client.company(ticker_symbol).company_name, last_price: client.price(ticker_symbol))
  #   rescue => exception
  #     return nil
  #   end
  # end

  def self.check_db(ticker_symbol)
    where(ticker: ticker_symbol).first
  end
end
