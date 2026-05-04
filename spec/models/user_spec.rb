require 'rails_helper'

RSpec.describe User, type: :model do
  it "belongs to a user and stock" do
    user_stock = create(:user_stock)

    expect(user_stock.user).to be_present
    expect(user_stock.stock).to be_present
  end
end
