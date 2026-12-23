FactoryBot.define do
  factory :user do
    account { Faker::Internet.unique.username }
    sequence(:name) { |n| "#{n}_#{Faker::Name.name}" }
    sequence(:email) { |n| "#{n}_#{Faker::Internet.email}" }
  end
end
