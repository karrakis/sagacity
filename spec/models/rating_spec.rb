require 'rails_helper'

RSpec.describe Rating, type: :model do
  let(:author) { create(:user) }
  let(:story) { create(:story, :final, user: author) }
  let(:reader) { create(:user) }

  subject(:rating) { build(:rating, user: reader, story: story) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:story) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:value) }
    it { is_expected.to validate_numericality_of(:value).only_integer.is_greater_than_or_equal_to(1).is_less_than_or_equal_to(5) }

    it "prevents rating a story twice" do
      create(:rating, user: reader, story: story)
      duplicate = build(:rating, user: reader, story: story)
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:story_id]).to include("already rated")
    end

    it "prevents rating a draft story" do
      draft = create(:story, user: create(:user))
      bad_rating = build(:rating, user: reader, story: draft)
      expect(bad_rating).not_to be_valid
      expect(bad_rating.errors[:story]).to include("must be finalized before it can be rated")
    end

    it "prevents an author from rating their own story" do
      own_rating = Rating.new(user: author, story: story, value: 3)
      expect(own_rating).not_to be_valid
      expect(own_rating.errors[:base]).to include("cannot rate your own story")
    end

    it "allows values 1 through 5" do
      (1..5).each do |v|
        r = build(:rating, user: create(:user), story: story, value: v)
        expect(r).to be_valid, "expected value #{v} to be valid"
      end
    end

    it "rejects value 0" do
      expect(build(:rating, user: reader, story: story, value: 0)).not_to be_valid
    end

    it "rejects value 6" do
      expect(build(:rating, user: reader, story: story, value: 6)).not_to be_valid
    end
  end
end
