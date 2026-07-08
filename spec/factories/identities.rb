FactoryBot.define do
  factory :identity do
    association :user
    provider { "google_oauth2" }
    uid { Faker::Number.unique.number(digits: 12).to_s }

    trait :google do
      provider { "google_oauth2" }
    end

    trait :facebook do
      provider { "facebook" }
    end
  end
end
