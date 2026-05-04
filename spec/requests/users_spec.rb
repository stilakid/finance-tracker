require 'swagger_helper'


RSpec.describe "Users", type: :request do
  let!(:user) { create(:user, email: "user1@test.com") }
  let!(:friend1) { create(:user, email: "user2@test.com") }
  let!(:friend2) { create(:user, email: "user3@test.com") }

  # user.

  before do
    create_list(:stock, 2).each do |stock|
      user.stocks << stock
    end

    Rails.application.routes_reloader.execute_unless_loaded
    sign_in user
  end



  path '/users' do
    get 'list users' do
      tags 'Users'
      produces 'application/json', 'text/html'

      response(200, 'users found') do

        context "HTML request" do
          let(:Accept) { 'text/html' }
          it "renders successfully" do |example|
            submit_request(example.metadata)

            expect(response).to have_http_status(:ok)
            expect(response.media_type).to eq("text/html")

            expect(response.body).to include("user1@test.com")
            expect(response.body).to include("user2@test.com")
            expect(response.body).to include("user3@test.com")
          end
        end

        context "JSON request" do
          schema type: :array,
                 items: {
                   type: :object,
                   properties: {
                     id: { type: :integer },
                     email: { type: :string },
                     first_name: { type: :string },
                     last_name: { type: :string },
                   },
                   required: [
                     :id,:email,:first_name,:last_name
                   ]
                 }
          let(:Accept) { 'application/json' }
          it "renders successfully" do |example|
            submit_request(example.metadata)
            assert_response_matches_metadata(example.metadata)

            expect(response).to have_http_status(:ok)
            expect(response.media_type).to eq("application/json")

            json = JSON.parse(response.body)
            expect(json.length).to eq(3)

            expect(response.body).to include(user.first_name)
            emails = json.map { |u| u["email"] }
            expect(emails).to include("user1@test.com", "user2@test.com", "user3@test.com")
          end
        end
      end
    end
  end

  path '/users/{id}' do
    parameter name: 'id', in: :path, type: :string, description: 'id'
    get 'show user' do
      tags 'Users'
      produces 'application/json', 'text/html'

      response(200, 'user found') do
        let(:id) { user.id}

        context "when user exists" do
          context "HTML request" do
            let(:Accept) { 'text/html' }
            it "renders successfully with tracked stocks" do |example|
              submit_request(example.metadata)

              expect(response).to have_http_status(:ok)
              expect(response.media_type).to eq("text/html")

              user.stocks.each do |stock|
                expect(response.body).to include(stock.ticker)
              end
            end
          end

          context "JSON request" do
            schema type: :object,
                   properties: {
                     id: { type: :integer },
                     email: { type: :string },
                     first_name: { type: :string },
                     last_name: { type: :string },
                   },
                   required: [
                     :id,:email,:first_name,:last_name
                   ]
            let(:Accept) { 'application/json' }
            it "returns user data" do |example|
              submit_request(example.metadata)
              assert_response_matches_metadata(example.metadata)

              expect(response).to have_http_status(:ok)
              expect(response.media_type).to eq("application/json")

              json = JSON.parse(response.body)
              expect(json["id"]).to eq(user.id)
            end
          end
        end
      end

      response(404, 'user not found') do
        let(:id) { -1 }
        context "when user does NOT exist" do
          context "HTML request" do
            let(:Accept) { 'text/html' }
            it "redirects to user_not_found_path" do |example|
              submit_request(example.metadata)

              expect(response).to redirect_to(user_not_found_path)
            end
          end

          context "JSON request" do
            schema type: :object,
                   properties: {
                     error: { type: :string },
                   },
                   required: [:error]
            let(:Accept) { 'application/json' }
            it "returns error JSON with 404" do |example|
              submit_request(example.metadata)
              assert_response_matches_metadata(example.metadata)

              expect(response).to have_http_status(:not_found)
              expect(response.media_type).to eq("application/json")

              json = JSON.parse(response.body)
              expect(json["error"]).to eq("User not found")
            end
          end
        end
      end
    end
  end
end
