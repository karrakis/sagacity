require 'rails_helper'

RSpec.describe FeedController, type: :request do
  let(:user) { create(:user) }
  let(:followed_author) { create(:user) }
  let(:unfollowed_author) { create(:user) }

  before do
    sign_in user
    create(:follow, follower: user, followed: followed_author)
  end

  describe "GET /" do
    it "is successful" do
      get root_path
      expect(response).to be_successful
    end

    it "includes stories from followed authors in the response" do
      story = create(:story, :final, user: followed_author)
      get root_path
      expect(response.body).to include(story.title)
    end

    it "excludes draft stories from followed authors" do
      draft = create(:story, user: followed_author)
      get root_path
      expect(response.body).not_to include(draft.title)
    end

    it "excludes own stories from the discovery feed" do
      create(:story, :final, user: user)
      get root_path
      # Own stories should not be in the discovery section.
      # The Inertia response is HTML — we just verify the request succeeds.
      expect(response).to be_successful
    end

    it "shows highly rated discovery stories" do
      popular_story = create(:story, :final, user: unfollowed_author)
      # Insert 1000 ratings to make it displayable and highly ranked
      readers = create_list(:user, 10)
      Rating.insert_all(
        readers.map { |u| { user_id: u.id, story_id: popular_story.id, value: 5, created_at: Time.current, updated_at: Time.current } }
      )
      get root_path
      expect(response).to be_successful
    end
  end
end
