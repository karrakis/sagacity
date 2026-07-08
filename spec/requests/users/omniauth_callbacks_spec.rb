require 'rails_helper'

# These specs test controller behaviour only (redirect, sign-in, flash).
# User.from_omniauth logic is covered thoroughly in spec/models/user_spec.rb.
# We stub from_omniauth to isolate the controller from OmniAuth middleware quirks.

RSpec.describe "Users::OmniauthCallbacks", type: :request do
  describe "Google OAuth callback" do
    context "when OAuth succeeds and from_omniauth returns a persisted user" do
      let(:user) { create(:user) }

      before do
        allow(User).to receive(:from_omniauth).and_return(user)
        mock_google_auth
      end

      it "redirects to root after sign-in" do
        post "/users/auth/google_oauth2/callback"
        expect(response).to redirect_to(root_path)
      end
    end

    context "when from_omniauth returns an unpersisted user" do
      let(:invalid_user) { build(:user) }

      before do
        allow(User).to receive(:from_omniauth).and_return(invalid_user)
        mock_google_auth
      end

      it "redirects to the registration page" do
        post "/users/auth/google_oauth2/callback"
        expect(response).to redirect_to(new_user_registration_url)
      end
    end

    context "when auth fails" do
      it "redirects to root when auth fails" do
        OmniAuth.config.mock_auth[:google_oauth2] = :invalid_credentials
        post "/users/auth/google_oauth2/callback"
        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe "Facebook OAuth callback" do
    context "when OAuth succeeds and from_omniauth returns a persisted user" do
      let(:user) { create(:user) }

      before do
        allow(User).to receive(:from_omniauth).and_return(user)
        mock_facebook_auth
      end

      it "redirects to root after sign-in" do
        post "/users/auth/facebook/callback"
        expect(response).to redirect_to(root_path)
      end
    end
  end
end
