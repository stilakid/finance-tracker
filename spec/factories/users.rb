FactoryBot.define do
  factory :user do
    email { "user@gmail.com" }
    password { "password" }
    password_confirmation { "password" }
    first_name { "user" }
    last_name { "name" }
  end
end
