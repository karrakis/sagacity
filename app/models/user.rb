class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: %i[google_oauth2 facebook]

  has_many :identities, dependent: :destroy

  validates :email, presence: true, uniqueness: { case_sensitive: false }

  # Allow OAuth-created accounts to have no password
  def password_required?
    super && identities.none?
  end

  def self.from_omniauth(auth)
    identity = Identity.find_or_create_by(provider: auth.provider, uid: auth.uid)

    if identity.user.present?
      identity.user
    else
      user = find_or_initialize_by(email: auth.info.email)
      user.name ||= auth.info.name if user.respond_to?(:name=)
      # Skip password validation for OAuth-only users on creation
      user.save(validate: false) if user.new_record?
      user.save!
      identity.update!(user: user)
      user
    end
  end
end
