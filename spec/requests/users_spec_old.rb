# require 'rails_helper'
#
# RSpec.describe "Users", type: :request do
#   let!(:user) { create(:user, email: "user1@test.com") }
#   let!(:friend1) { create(:user, email: "user2@test.com") }
#   let!(:friend2) { create(:user, email: "user3@test.com") }
#
#   # user.
#
#   before do
#     create_list(:stock, 2).each do |stock|
#       user.stocks << stock
#     end
#
#     Rails.application.routes_reloader.execute_unless_loaded
#     sign_in user
#   end
#
#
#   # Index
#   describe "GET /users" do
#     context "HTML request" do
#       it "renders successfully" do
#         get users_path, as: :html
#         expect(response).to have_http_status(:ok)
#         expect(response.media_type).to eq("text/html")
#
#         expect(response.body).to include("user1@test.com")
#         expect(response.body).to include("user2@test.com")
#         expect(response.body).to include("user3@test.com")
#       end
#     end
#
#     context "JSON request" do
#       it "renders successfully" do
#         get users_path, as: :json
#         expect(response).to have_http_status(:ok)
#         expect(response.media_type).to eq("application/json")
#
#         json = JSON.parse(response.body)
#         expect(json.length).to eq(3)
#
#         expect(response.body).to include(user.first_name)
#         emails = json.map { |u| u["email"] }
#         expect(emails).to include("user1@test.com", "user2@test.com", "user3@test.com")
#       end
#     end
#   end
#
#
#
#
#   # Show
#   describe "GET /users/:id" do
#     context "when user exists" do
#       context "HTML request" do
#         it "renders successfully with tracked stocks" do
#           get user_path(user), as: :html
#
#           expect(response).to have_http_status(:ok)
#           expect(response.media_type).to eq("text/html")
#
#           user.stocks.each do |stock|
#             expect(response.body).to include(stock.ticker)
#           end
#         end
#       end
#
#       context "JSON request" do
#         it "returns user data" do
#           get user_path(user), as: :json
#
#           expect(response).to have_http_status(:ok)
#           expect(response.media_type).to eq("application/json")
#
#           json = JSON.parse(response.body)
#           expect(json["id"]).to eq(user.id)
#         end
#       end
#     end
#
#     context "when user does NOT exist" do
#       let(:invalid_id) { -1 }
#
#       context "HTML request" do
#         it "redirects to user_not_found_path" do
#           get user_path(invalid_id), as: :html
#
#           expect(response).to redirect_to(user_not_found_path)
#         end
#       end
#
#       context "JSON request" do
#         it "returns error JSON with 404" do
#           get user_path(invalid_id), as: :json
#
#           expect(response).to have_http_status(:not_found)
#           expect(response.media_type).to eq("application/json")
#
#           json = JSON.parse(response.body)
#           expect(json["error"]).to eq("User not found")
#         end
#       end
#     end
#   end
# end
#
# #
# # describe "GET /search_friend" do
# #   context "" do
# #     it "" do
# #       get search_friend_path, as: :html
# #
# #
# #     end
# #   end
# # end
#
