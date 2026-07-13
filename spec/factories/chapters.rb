FactoryBot.define do
  factory :chapter do
    association :story
    title { Faker::Lorem.sentence(word_count: 4) }
    content { Faker::Lorem.paragraphs(number: 3).join("\n\n") }
    status { :draft }
    position { nil } # auto-set by before_create callback

    trait :final do
      status { :final }
    end
  end
end
