require 'rails_helper'

RSpec.describe SavedStory, type: :model do
  subject(:saved_story) { build(:saved_story) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:story) }
  end

  describe "validations" do
    it "prevents a user from saving the same story twice" do
      saved = create(:saved_story)
      duplicate = build(:saved_story, user: saved.user, story: saved.story)
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:story_id]).to include("already saved")
    end

    it "allows the same story to be saved by different users" do
      story = create(:story)
      create(:saved_story, story: story)
      second = build(:saved_story, story: story)
      expect(second).to be_valid
    end
  end
end
