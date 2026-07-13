class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: %i[google_oauth2 facebook]

  has_many :identities, dependent: :destroy
  has_many :stories, dependent: :destroy
  has_many :saved_stories, dependent: :destroy
  has_many :saved, through: :saved_stories, source: :story
  has_many :ratings, dependent: :destroy
  has_many :inline_comments, dependent: :destroy

  # Follow relationships
  has_many :active_follows, class_name: "Follow", foreign_key: :follower_id, dependent: :destroy
  has_many :passive_follows, class_name: "Follow", foreign_key: :followed_id, dependent: :destroy
  has_many :following, through: :active_follows, source: :followed
  has_many :followers, through: :passive_follows, source: :follower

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
