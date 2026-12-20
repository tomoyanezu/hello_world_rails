FactoryBot.define do
  factory :user do
    account { Faker::Internet.unique.username }
    name { Faker::Name.name }
    email { Faker::Internet.email }
  end
end
