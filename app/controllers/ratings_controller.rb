class RatingsController < ApplicationController
  def create
    story = Story.final.find(params[:story_id])
    rating = current_user.ratings.find_or_initialize_by(story: story)
    rating.value = rating_params[:value]

    if rating.save
      redirect_back fallback_location: story_path(story), notice: "Rating saved."
    else
      redirect_back fallback_location: story_path(story),
                    alert: rating.errors.full_messages.to_sentence
    end
  end

  private

  def rating_params
    params.expect(rating: [:value])
  end
end
