FactoryBot.define do
  factory :saved_story do
    association :user
    association :story
  end
end
