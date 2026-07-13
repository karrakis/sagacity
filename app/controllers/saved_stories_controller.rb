class SavedStoriesController < ApplicationController
  def create
    story = Story.final.find(params[:story_id])
    saved = current_user.saved_stories.build(story: story)

    if saved.save
      redirect_back fallback_location: root_path, notice: "Story saved."
    else
      redirect_back fallback_location: root_path,
                    alert: saved.errors.full_messages.to_sentence
    end
  end

  def destroy
    saved = current_user.saved_stories.find_by!(story_id: params[:story_id])
    saved.destroy
    redirect_back fallback_location: root_path, notice: "Story removed from saved."
  end
end
