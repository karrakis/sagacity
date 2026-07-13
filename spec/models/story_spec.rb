require 'rails_helper'

RSpec.describe Story, type: :model do
  subject(:story) { build(:story) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:chapters).dependent(:destroy) }
    it { is_expected.to have_many(:saved_stories).dependent(:destroy) }
    it { is_expected.to have_many(:savers).through(:saved_stories) }
    it { is_expected.to have_many(:ratings).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_length_of(:title).is_at_most(255) }
    it { is_expected.to validate_presence_of(:status) }
  end

  describe "enums" do
    it { is_expected.to define_enum_for(:status).with_values(draft: 0, final: 1) }
  end

  describe "cannot_unfinalize" do
    let(:story) { create(:story, :final) }

    it "prevents a final story from being changed back to draft" do
      story.status = :draft
      expect(story).not_to be_valid
      expect(story.errors[:status]).to include("cannot be changed back to draft once finalized")
    end

    it "allows a draft story to be finalized" do
      draft = create(:story)
      draft.status = :final
      expect(draft).to be_valid
    end
  end

  describe "#displayable_rating" do
    let(:story) { create(:story, :final) }
    let(:other_users) { create_list(:user, 5) }

    context "when the story is a draft" do
      it "returns nil" do
        expect(build(:story).displayable_rating).to be_nil
      end
    end

    context "when the story has fewer than 1000 ratings" do
      before do
        other_users.each { |u| create(:rating, user: u, story: story, value: 5) }
      end

      it "returns nil (hides the rating)" do
        expect(story.displayable_rating).to be_nil
      end
    end

    context "when the story has 1000 or more ratings" do
      before do
        # Bulk insert 1000 ratings from distinct users
        users = create_list(:user, 1000)
        Rating.insert_all(
          users.map { |u| { user_id: u.id, story_id: story.id, value: 4, created_at: Time.current, updated_at: Time.current } }
        )
      end

      it "returns the average rating" do
        expect(story.reload.displayable_rating).to eq(4.0)
      end
    end
  end

  describe "#average_rating" do
    let(:story) { create(:story, :final) }

    it "returns the average regardless of vote count (for algorithmic use)" do
      user = create(:user)
      create(:rating, user: user, story: story, value: 3)
      expect(story.average_rating).to eq(3.0)
    end

    it "returns nil when there are no ratings" do
      expect(story.average_rating).to be_nil
    end
  end
end
