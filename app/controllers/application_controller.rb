class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :authenticate_user!

  # Share current user with all Inertia pages
  inertia_share do
    if current_user
      {
        auth: {
          user: {
            id: current_user.id,
            name: current_user.name,
            email: current_user.email
          }
        }
      }
    else
      { auth: { user: nil } }
    end
  end

  private

  def require_ownership!(record)
    owner_id = record.try(:user_id) || record.try(:follower_id)
    return if owner_id == current_user.id

    render inertia: "Errors/Forbidden", status: :forbidden
  end
end
