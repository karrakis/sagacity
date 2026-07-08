require 'rails_helper'

RSpec.describe User, type: :model do
  subject(:user) { build(:user) }

  describe "validations" do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email).case_insensitive }
  end

  describe "associations" do
    it { is_expected.to have_many(:identities).dependent(:destroy) }
  end

  describe "#password_required?" do
    context "when user has no OAuth identities" do
      it "requires a password" do
        expect(user.password_required?).to be true
      end
    end

    context "when user has an OAuth identity" do
      it "does not require a password" do
        user.save!
        create(:identity, user: user)
        user.reload
        expect(user.password_required?).to be false
      end
    end
  end

  describe ".from_omniauth" do
    let(:auth) do
      OmniAuth::AuthHash.new(
        provider: "google_oauth2",
        uid: "111222333",
        info: { email: "oauth@example.com", name: "OAuth User" }
      )
    end

    context "when no matching identity exists" do
      it "creates a new identity and user" do
        expect { User.from_omniauth(auth) }.to change(Identity, :count).by(1)
      end

      it "sets the user's name from the OAuth payload" do
        user = User.from_omniauth(auth)
        expect(user.name).to eq("OAuth User")
      end

      it "returns a persisted user" do
        expect(User.from_omniauth(auth)).to be_persisted
      end
    end

    context "when an identity already exists for this provider and uid" do
      let!(:existing_user) { create(:user) }
      let!(:existing_identity) { create(:identity, user: existing_user, provider: "google_oauth2", uid: "111222333") }

      it "returns the existing user" do
        expect(User.from_omniauth(auth)).to eq(existing_user)
      end

      it "does not create a new user" do
        expect { User.from_omniauth(auth) }.not_to change(User, :count)
      end

      it "does not create a new identity" do
        expect { User.from_omniauth(auth) }.not_to change(Identity, :count)
      end
    end

    context "when a user with the same email already exists but no identity" do
      let!(:existing_user) { create(:user, email: "oauth@example.com") }

      it "links the new identity to the existing user" do
        returned_user = User.from_omniauth(auth)
        expect(returned_user).to eq(existing_user)
      end

      it "creates a new identity linked to the existing user" do
        expect { User.from_omniauth(auth) }.to change(Identity, :count).by(1)
        expect(Identity.last.user).to eq(existing_user)
      end
    end
  end
end
