require 'rails_helper'

RSpec.describe RatingsController, type: :request do
  let(:author) { create(:user) }
  let(:reader) { create(:user) }
  let(:story) { create(:story, :final, user: author) }

  before { sign_in reader }

  describe "POST /stories/:story_id/rating" do
    it "creates a rating" do
      expect {
        post story_rating_path(story), params: { rating: { value: 4 } }
      }.to change(Rating, :count).by(1)
      expect(response).to be_redirect
    end

    it "updates an existing rating (upsert)" do
      create(:rating, user: reader, story: story, value: 3)
      expect {
        post story_rating_path(story), params: { rating: { value: 5 } }
      }.not_to change(Rating, :count)
      expect(reader.ratings.find_by(story: story).value).to eq(5)
    end

    it "rejects an out-of-range value" do
      post story_rating_path(story), params: { rating: { value: 6 } }
      expect(Rating.count).to eq(0)
      expect(response).to be_redirect
    end

    it "prevents an author from rating their own story" do
      sign_in author
      expect {
        post story_rating_path(story), params: { rating: { value: 5 } }
      }.not_to change(Rating, :count)
    end

    it "cannot rate a draft story" do
      draft = create(:story, user: author)
      expect {
        post story_rating_path(draft), params: { rating: { value: 4 } }
      }.not_to change(Rating, :count)
    end
  end
end
