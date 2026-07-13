FactoryBot.define do
  factory :story do
    association :user
    title { Faker::Book.title }
    synopsis { Faker::Lorem.paragraph }
    status { :draft }

    trait :final do
      status { :final }
    end

    trait :with_chapters do
      after(:create) do |story|
        create_list(:chapter, 3, story: story)
      end
    end
  end
end
