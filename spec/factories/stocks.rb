FactoryBot.define do
  factory :stock do
    ticker { "AAPL" }
    name { "Apple Inc" }
    last_price { 0 }
  end
end
