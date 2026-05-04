# require 'swagger_helper'
#
# RSpec.describe 'users', type: :request do
#   let!(:user) { create(:user, email: "user1@test.com") }
#   let!(:friend1) { create(:user, email: "user2@test.com") }
#   let!(:friend2) { create(:user, email: "user3@test.com") }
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
#   path '/users' do
#     get 'list users' do
#       tags 'Users'
#       produces 'application/json', 'text/html'
#
#       response(200, 'users found (HTML)') do
#         let(:Accept) { 'text/html' }
#         run_test! do |response|
#           expect(response.media_type).to eq("text/html")
#           expect(response.body).to include("user1@test.com")
#           expect(response.body).to include("user2@test.com")
#           expect(response.body).to include("user3@test.com")
#         end
#       end
#
#       response(200, 'users found (JSON)') do
#         schema type: :array,
#                items: {
#                  type: :object,
#                  properties: {
#                    id: { type: :integer },
#                    email: { type: :string },
#                    first_name: { type: :string },
#                    last_name: { type: :string },
#                  }
#                }
#         let(:Accept) { 'application/json' }
#
#         run_test! do |response|
#           json = JSON.parse(response.body)
#           expect(json.length).to eq(3)
#
#           emails = json.map { |u| u["email"] }
#           expect(emails).to include("user1@test.com", "user2@test.com", "user3@test.com")
#         end
#       end
#     end
#   end
#
#   path '/users/{id}' do
#     # You'll want to customize the parameter types...
#     parameter name: 'id', in: :path, type: :string, description: 'id'
#
#     get 'show user' do
#       tags "Users"
#       produces 'application/json', 'text/html'
#
#       response(200, 'user found (HTML') do
#         let(:Accept) { 'text/html' }
#         let(:id) { user.id}
#
#         run_test! do |response|
#           expect(response.media_type).to eq("text/html")
#
#           user.stocks.each do |stock|
#             expect(response.body).to include(stock.ticker)
#           end
#         end
#       end
#
#       response(200, 'user found (JSON') do
#         schema type: :object,
#                properties: {
#                  id: { type: :integer },
#                  email: { type: :string },
#                  first_name: { type: :string },
#                  last_name: { type: :string },
#                }
#         let(:Accept) { 'application/json' }
#         let(:id) { user.id}
#
#
#         run_test! do |response|
#           expect(response.media_type).to eq("application/json")
#
#           json = JSON.parse(response.body)
#           expect(json["id"]).to eq(user.id)
#         end
#       end
#     end
#   end
#
#
#
#
#
#   # path '/my_portfolio' do
#   #
#   #   get('my_portfolio user') do
#   #     response(200, 'successful') do
#   #
#   #       after do |example|
#   #         example.metadata[:response][:content] = {
#   #           'application/json' => {
#   #             example: JSON.parse(response.body, symbolize_names: true)
#   #           }
#   #         }
#   #       end
#   #       run_test!
#   #     end
#   #   end
#   # end
#   #
#   # path '/my_friends' do
#   #
#   #   get('my_friends user') do
#   #     response(200, 'successful') do
#   #
#   #       after do |example|
#   #         example.metadata[:response][:content] = {
#   #           'application/json' => {
#   #             example: JSON.parse(response.body, symbolize_names: true)
#   #           }
#   #         }
#   #       end
#   #       run_test!
#   #     end
#   #   end
#   # end
#   #
#   # path '/search_friend' do
#   #
#   #   get('search user') do
#   #     response(200, 'successful') do
#   #
#   #       after do |example|
#   #         example.metadata[:response][:content] = {
#   #           'application/json' => {
#   #             example: JSON.parse(response.body, symbolize_names: true)
#   #           }
#   #         }
#   #       end
#   #       run_test!
#   #     end
#   #   end
#   # end
#
#   # path '/user_not_found' do
#   #
#   #   get('user_not_found user') do
#   #     response(200, 'successful') do
#   #
#   #       after do |example|
#   #         example.metadata[:response][:content] = {
#   #           'application/json' => {
#   #             example: JSON.parse(response.body, symbolize_names: true)
#   #           }
#   #         }
#   #       end
#   #       run_test!
#   #     end
#   #   end
#   # end
#
# end
