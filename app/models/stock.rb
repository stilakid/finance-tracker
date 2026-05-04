class Stock < ApplicationRecord
  has_many :user_stocks
  has_many :users, through: :user_stocks

  validates :name, :ticker, presence: true

  def self.new_lookup(ticker_symbol)
    FinnhubRuby.configure do |config|
      config.api_key["api_key"] = Rails.application.credentials.finnhub_client[:api_key]
    end

    client = FinnhubRuby::DefaultApi.new(api_key: Rails.application.credentials.finnhub_client[:api_key])

    begin
      new(ticker: ticker_symbol, name: client.company_profile2({ symbol: ticker_symbol })["name"], last_price: client.quote(ticker_symbol)["c"].to_f)
    rescue => exception
      nil
    end
  end

  def self.check_db(ticker_symbol)
    where(ticker: ticker_symbol).first
  end

  def self.search_db(param)
    param.strip!
    (ticker_matches(param) + name_matches(param)).uniq
  end


  def self.ticker_matches(param)
    matches("ticker", param)
  end

  def self.name_matches(param)
    matches("name", param)
  end

  # Returns an array of matches.
  # Returns an empty array if no matches are found.
  def self.matches(field_name, param)
    where("#{field_name} like ?", "%#{param}%")
  end
end
