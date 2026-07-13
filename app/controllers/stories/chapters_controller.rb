module Stories
  class ChaptersController < ApplicationController
    before_action :set_story
    before_action :require_story_ownership!
    before_action :set_chapter, only: %i[show edit update destroy]

    def show
      comments = @chapter.inline_comments.where(chapter: @chapter).order(created_at: :asc)
      render inertia: "Stories/Chapters/Show", props: {
        story: serialize_story(@story),
        chapter: serialize_chapter_full(@chapter),
        inline_comments: comments.map { |c| serialize_comment(c) },
        is_author: true
      }
    end

    def new
      render inertia: "Stories/Chapters/New", props: { story: serialize_story(@story) }
    end

    def create
      chapter = @story.chapters.build(chapter_params)
      if chapter.save
        redirect_to story_chapter_path(@story, chapter), notice: "Chapter created."
      else
        redirect_to new_story_chapter_path(@story), inertia: { errors: chapter.errors.as_json }
      end
    end

    def edit
      render inertia: "Stories/Chapters/Edit", props: {
        story: serialize_story(@story),
        chapter: serialize_chapter_full(@chapter)
      }
    end

    def update
      if @chapter.update(chapter_params)
        redirect_to story_chapter_path(@story, @chapter), notice: "Chapter updated."
      else
        redirect_to edit_story_chapter_path(@story, @chapter), inertia: { errors: @chapter.errors.as_json }
      end
    end

    def destroy
      @chapter.destroy
      redirect_to story_path(@story), notice: "Chapter deleted."
    end

    private

    def set_story
      @story = current_user.stories.find(params[:story_id])
    end

    def set_chapter
      @chapter = @story.chapters.find(params[:id])
    end

    def require_story_ownership!
      require_ownership!(@story)
    end

    def chapter_params
      params.expect(chapter: %i[title content status position])
    end

    def serialize_story(story)
      { id: story.id, title: story.title, status: story.status }
    end

    def serialize_chapter_full(chapter)
      {
        id: chapter.id,
        title: chapter.title,
        content: chapter.content,
        position: chapter.position,
        status: chapter.status
      }
    end

    def serialize_comment(comment)
      {
        id: comment.id,
        anchor: comment.anchor,
        body: comment.body,
        user: { id: comment.user.id, name: comment.user.name },
        created_at: comment.created_at
      }
    end
  end
end
