FactoryBot.define do
  factory :rating do
    association :user
    association :story, factory: [:story, :final]
    value { rand(1..5) }

    after(:build) do |rating|
      # Ensure the rater is not the story author
      if rating.story.user == rating.user
        rating.user = create(:user)
      end
    end
  end
end
