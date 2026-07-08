FactoryBot.define do
  factory :user do
    email { Faker::Internet.unique.email }
    name  { Faker::Name.name }
    password { Faker::Internet.password(min_length: 12) }
    password_confirmation { password }

    trait :oauth_only do
      password { nil }
      password_confirmation { nil }
    end
  end
end
