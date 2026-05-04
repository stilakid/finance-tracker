class StockBlueprint < Blueprinter::Base
  identifier :id
  fields :name, :ticker, :last_price
end