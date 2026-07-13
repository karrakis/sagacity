require 'rails_helper'

RSpec.describe "Stories::InlineComments", type: :request do
  let(:user) { create(:user) }
  let(:author) { create(:user) }
  let(:story) { create(:story, :final, user: author) }
  let(:chapter) { create(:chapter, story: story, position: 0) }

  before { sign_in user }

  describe "POST /stories/:story_id/chapters/:chapter_id/inline_comments" do
    context "with valid params" do
      it "creates a comment and redirects back to the chapter" do
        expect {
          post story_chapter_inline_comments_path(story, chapter),
               params: { inline_comment: { anchor: "paragraph-1", body: "Great line!" } }
        }.to change(InlineComment, :count).by(1)
        expect(response).to redirect_to(story_chapter_path(story, chapter))
      end
    end

    context "on a draft story" do
      it "does not create a comment" do
        draft_story = create(:story, user: author)
        draft_chapter = create(:chapter, story: draft_story, position: 0)
        expect {
          post story_chapter_inline_comments_path(draft_story, draft_chapter),
               params: { inline_comment: { anchor: "p-1", body: "hey" } }
        }.not_to change(InlineComment, :count)
      end
    end
  end

  describe "DELETE /stories/:story_id/chapters/:chapter_id/inline_comments/:id" do
    it "deletes the user's own comment" do
      comment = create(:inline_comment, user: user, chapter: chapter)
      expect {
        delete story_chapter_inline_comment_path(story, chapter, comment)
      }.to change(InlineComment, :count).by(-1)
    end

    it "cannot delete another user's comment" do
      other_comment = create(:inline_comment, user: author, chapter: chapter)
      expect {
        delete story_chapter_inline_comment_path(story, chapter, other_comment)
      }.not_to change(InlineComment, :count)
    end
  end
end
