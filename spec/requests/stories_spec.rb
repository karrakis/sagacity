require 'rails_helper'

RSpec.describe StoriesController, type: :request do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }

  before { sign_in user }

  describe "GET /stories" do
    it "renders the index with the user's stories" do
      create_list(:story, 2, user: user)
      create(:story, user: other_user) # should not appear

      get stories_path
      expect(response).to be_successful
    end
  end

  describe "GET /stories/:id" do
    it "renders a story the user authored" do
      story = create(:story, user: user)
      get story_path(story)
      expect(response).to be_successful
    end

    it "renders a final story from another user" do
      story = create(:story, :final, user: other_user)
      get story_path(story)
      expect(response).to be_successful
    end
  end

  describe "GET /stories/new" do
    it "renders the new story page" do
      get new_story_path
      expect(response).to be_successful
    end
  end

  describe "POST /stories" do
    context "with valid params" do
      let(:valid_params) { { story: { title: "My Novel", synopsis: "About things.", status: "draft" } } }

      it "creates a story and redirects" do
        expect { post stories_path, params: valid_params }.to change(Story, :count).by(1)
        expect(response).to redirect_to(story_path(Story.last))
      end
    end

    context "with invalid params" do
      it "redirects back with errors" do
        post stories_path, params: { story: { title: "", status: "draft" } }
        expect(response).to redirect_to(new_story_path)
      end
    end
  end

  describe "GET /stories/:id/edit" do
    context "as the author" do
      it "renders the edit page" do
        story = create(:story, user: user)
        get edit_story_path(story)
        expect(response).to be_successful
      end
    end

    context "as another user" do
      it "returns forbidden" do
        story = create(:story, user: other_user)
        get edit_story_path(story)
        expect(response).to have_http_status(:forbidden)
      end
    end
  end

  describe "PATCH /stories/:id" do
    context "as the author" do
      it "updates the story and redirects" do
        story = create(:story, user: user)
        patch story_path(story), params: { story: { title: "Updated Title" } }
        expect(response).to redirect_to(story_path(story))
        expect(story.reload.title).to eq("Updated Title")
      end
    end

    context "as another user" do
      it "returns forbidden" do
        story = create(:story, user: other_user)
        patch story_path(story), params: { story: { title: "Hacked" } }
        expect(response).to have_http_status(:forbidden)
      end
    end
  end

  describe "DELETE /stories/:id" do
    context "as the author" do
      it "deletes the story and redirects" do
        story = create(:story, user: user)
        expect { delete story_path(story) }.to change(Story, :count).by(-1)
        expect(response).to redirect_to(stories_path)
      end
    end

    context "as another user" do
      it "returns forbidden" do
        story = create(:story, user: other_user)
        expect { delete story_path(story) }.not_to change(Story, :count)
        expect(response).to have_http_status(:forbidden)
      end
    end
  end

  describe "authentication" do
    before { sign_out user }

    it "redirects unauthenticated users to sign in" do
      get stories_path
      expect(response).to redirect_to(new_user_session_path)
    end
  end
end
