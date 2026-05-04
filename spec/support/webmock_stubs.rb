module WebmockStubs
  def stub_stock_api(ticker:)
    stub_request(:get, "https://api.finnhub.io/api/v1/stock/profile2?symbol=#{ticker}&token=#{Rails.application.credentials.finnhub_client[:api_key]}").
      with(
        headers: {
          'Accept'=>'application/json',
          'Accept-Encoding'=>'gzip;q=1.0,deflate;q=0.6,identity;q=0.3',
          'Host'=>'api.finnhub.io',
          'User-Agent'=>'finnhub/ruby/2.0.6'
        }
      ).to_return(
        status: 200,
        body: {
          name: "#{ticker} Corporation",
          ticker: ticker,
          country: "US",
          marketCapitalization: 1000000
        }.to_json,
        headers: {
          "Content-Type" => "application/json"
        }
      )

    stub_request(:get, "https://api.finnhub.io/api/v1/quote?symbol=#{ticker}&token=#{Rails.application.credentials.finnhub_client[:api_key]}").
      with(
        headers: {
          'Accept'=>'application/json',
          'Accept-Encoding'=>'gzip;q=1.0,deflate;q=0.6,identity;q=0.3',
          'Host'=>'api.finnhub.io',
          'User-Agent'=>'finnhub/ruby/2.0.6'
        }).
      to_return(
        status: 200,
        body: {
          c: 123.45,   # current price
          h: 130.0,
          l: 120.0,
          o: 125.0,
          pc: 122.0
        }.to_json,
        headers: {
          "Content-Type" => "application/json"
        }
      )
  end
end
