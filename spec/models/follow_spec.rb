require 'rails_helper'

RSpec.describe Follow, type: :model do
  let(:follower) { create(:user) }
  let(:followed) { create(:user) }

  subject(:follow) { build(:follow, follower: follower, followed: followed) }

  describe "associations" do
    it { is_expected.to belong_to(:follower).class_name("User") }
    it { is_expected.to belong_to(:followed).class_name("User") }
  end

  describe "validations" do
    it "prevents following the same user twice" do
      create(:follow, follower: follower, followed: followed)
      duplicate = build(:follow, follower: follower, followed: followed)
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:followed_id]).to include("already followed")
    end

    it "allows a user to be followed by multiple followers" do
      create(:follow, followed: followed)
      second = build(:follow, follower: create(:user), followed: followed)
      expect(second).to be_valid
    end

    it "prevents a user from following themselves" do
      self_follow = build(:follow, follower: follower, followed: follower)
      expect(self_follow).not_to be_valid
      expect(self_follow.errors[:followed_id]).to include("cannot follow yourself")
    end
  end
end
