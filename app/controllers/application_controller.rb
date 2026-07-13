class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :authenticate_user!

  inertia_share do
    shared = {}
    shared[:auth] = if current_user
      { user: { id: current_user.id, name: current_user.name, email: current_user.email } }
    else
      { user: nil }
    end
    shared[:flash] = { notice: flash[:notice], alert: flash[:alert] }.compact
    shared
  end

  private

  def require_ownership!(record)
    owner_id = record.try(:user_id) || record.try(:follower_id)
    return if owner_id == current_user.id

    render inertia: "Errors/Forbidden", status: :forbidden
  end
end
