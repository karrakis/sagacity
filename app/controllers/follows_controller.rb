class FollowsController < ApplicationController
  def create
    followed = User.find(params[:followed_id])
    follow = current_user.active_follows.build(followed: followed)

    if follow.save
      redirect_back fallback_location: root_path, notice: "Now following #{followed.name}."
    else
      redirect_back fallback_location: root_path,
                    alert: follow.errors.full_messages.to_sentence
    end
  end

  def destroy
    follow = current_user.active_follows.find_by!(followed_id: params[:followed_id])
    follow.destroy
    redirect_back fallback_location: root_path, notice: "Unfollowed."
  end
end
