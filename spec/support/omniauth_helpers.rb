module OmniauthHelpers
  def google_auth_hash(overrides = {})
    OmniAuth::AuthHash.new({
      provider: "google_oauth2",
      uid: "123456789",
      info: {
        email: "test@example.com",
        name: "Test User"
      },
      credentials: {
        token: "mock_token",
        expires_at: 1.hour.from_now.to_i
      }
    }.deep_merge(overrides))
  end

  def facebook_auth_hash(overrides = {})
    OmniAuth::AuthHash.new({
      provider: "facebook",
      uid: "987654321",
      info: {
        email: "test@example.com",
        name: "Test User"
      },
      credentials: {
        token: "mock_token",
        expires_at: 1.hour.from_now.to_i
      }
    }.deep_merge(overrides))
  end

  def mock_google_auth(overrides = {})
    auth = google_auth_hash(overrides)
    OmniAuth.config.mock_auth[:google_oauth2] = auth
    Rails.application.env_config["omniauth.auth"] = auth
  end

  def mock_facebook_auth(overrides = {})
    auth = facebook_auth_hash(overrides)
    OmniAuth.config.mock_auth[:facebook] = auth
    Rails.application.env_config["omniauth.auth"] = auth
  end
end

RSpec.configure do |config|
  config.include OmniauthHelpers, type: :request

  config.before(:each, type: :request) do
    OmniAuth.config.test_mode = true
  end

  config.after(:each, type: :request) do
    OmniAuth.config.test_mode = false
    OmniAuth.config.mock_auth[:google_oauth2] = nil
    OmniAuth.config.mock_auth[:facebook] = nil
    Rails.application.env_config.delete("omniauth.auth")
  end
end
