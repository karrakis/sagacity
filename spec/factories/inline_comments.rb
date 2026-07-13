FactoryBot.define do
  factory :inline_comment do
    association :user
    association :chapter, factory: [:chapter, :final]
    anchor { "paragraph-#{rand(1..20)}" }
    body { Faker::Lorem.sentence }

    after(:build) do |comment|
      # Ensure the chapter's story is final so the validation passes
      comment.chapter.story.update!(status: :final) if comment.chapter.story.draft?
    end
  end
end
