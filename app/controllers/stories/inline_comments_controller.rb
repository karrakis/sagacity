module Stories
  class InlineCommentsController < ApplicationController
    before_action :set_chapter

    def create
      comment = current_user.inline_comments.build(
        comment_params.merge(chapter: @chapter)
      )
      if comment.save
        redirect_to story_chapter_path(@chapter.story, @chapter), notice: "Comment added."
      else
        redirect_back fallback_location: story_chapter_path(@chapter.story, @chapter),
                      inertia: { errors: comment.errors.as_json }
      end
    end

    def destroy
      comment = current_user.inline_comments.find(params[:id])
      comment.destroy
      redirect_back fallback_location: story_chapter_path(@chapter.story, @chapter), notice: "Comment deleted."
    end

    private

    def set_chapter
      story = Story.final.find(params[:story_id])
      @chapter = story.chapters.find(params[:chapter_id])
    end

    def comment_params
      params.expect(inline_comment: %i[anchor body])
    end
  end
end
