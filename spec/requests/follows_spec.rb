require 'rails_helper'

RSpec.describe FollowsController, type: :request do
  let(:user) { create(:user) }
  let(:target) { create(:user) }

  before { sign_in user }

  describe "POST /follows" do
    it "creates a follow relationship" do
      expect {
        post follows_path, params: { followed_id: target.id }
      }.to change(Follow, :count).by(1)
      expect(response).to be_redirect
    end

    it "returns an error when trying to follow yourself" do
      post follows_path, params: { followed_id: user.id }
      expect(Follow.count).to eq(0)
      expect(response).to be_redirect
    end

    it "returns an error when already following" do
      create(:follow, follower: user, followed: target)
      expect {
        post follows_path, params: { followed_id: target.id }
      }.not_to change(Follow, :count)
    end
  end

  describe "DELETE /follows/:followed_id" do
    it "removes the follow relationship" do
      create(:follow, follower: user, followed: target)
      expect {
        delete follow_path(target.id)
      }.to change(Follow, :count).by(-1)
      expect(response).to be_redirect
    end

    it "returns 404 when the follow does not exist" do
      delete follow_path(target.id)
      expect(response).to have_http_status(:not_found)
    end
  end
end
