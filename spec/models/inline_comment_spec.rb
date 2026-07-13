require 'rails_helper'

RSpec.describe InlineComment, type: :model do
  subject(:comment) { build(:inline_comment) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:chapter) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:body) }
    it { is_expected.to validate_presence_of(:anchor) }

    context "when the story is a draft" do
      it "is invalid" do
        draft_story = create(:story) # status: :draft by default
        chapter = create(:chapter, story: draft_story, position: 0)
        comment = InlineComment.new(user: create(:user), chapter: chapter, anchor: "p-1", body: "hello")
        expect(comment).not_to be_valid
        expect(comment.errors[:base]).to include("can only comment on chapters of finalized stories")
      end
    end

    context "when the story is final" do
      it "is valid" do
        final_story = create(:story, :final)
        chapter = create(:chapter, story: final_story, position: 0)
        comment = InlineComment.new(user: create(:user), chapter: chapter, anchor: "p-1", body: "hello")
        expect(comment).to be_valid
      end
    end
  end
end
