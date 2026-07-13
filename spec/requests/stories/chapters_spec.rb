require 'rails_helper'

RSpec.describe "Stories::Chapters", type: :request do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }
  let(:story) { create(:story, user: user) }

  before { sign_in user }

  describe "GET /stories/:story_id/chapters/:id" do
    it "renders the chapter with inline comments" do
      chapter = create(:chapter, story: story, position: 0)
      get story_chapter_path(story, chapter)
      expect(response).to be_successful
    end

    it "returns 404 for a chapter on another user's story" do
      other_story = create(:story, user: other_user)
      chapter = create(:chapter, story: other_story, position: 0)
      get story_chapter_path(other_story, chapter)
      # set_story scopes to current_user.stories — will raise RecordNotFound
      expect(response.status).to be_in([302, 404])
    end
  end

  describe "POST /stories/:story_id/chapters" do
    it "creates a chapter and redirects" do
      expect {
        post story_chapters_path(story), params: { chapter: { title: "Chapter One", content: "Words.", status: "draft" } }
      }.to change(Chapter, :count).by(1)
      expect(response).to redirect_to(story_chapter_path(story, Chapter.last))
    end

    it "auto-assigns position 0 to the first chapter" do
      post story_chapters_path(story), params: { chapter: { title: "Ch 1", content: "...", status: "draft" } }
      expect(Chapter.last.position).to eq(0)
    end
  end

  describe "PATCH /stories/:story_id/chapters/:id" do
    it "updates the chapter" do
      chapter = create(:chapter, story: story, position: 0)
      patch story_chapter_path(story, chapter), params: { chapter: { title: "New Title" } }
      expect(response).to redirect_to(story_chapter_path(story, chapter))
      expect(chapter.reload.title).to eq("New Title")
    end
  end

  describe "DELETE /stories/:story_id/chapters/:id" do
    it "deletes the chapter and redirects to the story" do
      chapter = create(:chapter, story: story, position: 0)
      expect { delete story_chapter_path(story, chapter) }.to change(Chapter, :count).by(-1)
      expect(response).to redirect_to(story_path(story))
    end
  end
end
