require 'rails_helper'

RSpec.describe SavedStoriesController, type: :request do
  let(:user) { create(:user) }
  let(:story) { create(:story, :final, user: create(:user)) }

  before { sign_in user }

  describe "POST /stories/:story_id/saved_story" do
    it "saves the story" do
      expect {
        post story_saved_story_path(story)
      }.to change(SavedStory, :count).by(1)
      expect(response).to be_redirect
    end

    it "cannot save a draft story" do
      draft = create(:story, user: create(:user))
      expect {
        post story_saved_story_path(draft)
      }.not_to change(SavedStory, :count)
    end

    it "cannot save the same story twice" do
      create(:saved_story, user: user, story: story)
      expect {
        post story_saved_story_path(story)
      }.not_to change(SavedStory, :count)
    end
  end

  describe "DELETE /stories/:story_id/saved_story" do
    it "unsaves the story" do
      create(:saved_story, user: user, story: story)
      expect {
        delete story_saved_story_path(story)
      }.to change(SavedStory, :count).by(-1)
      expect(response).to be_redirect
    end
  end
end
