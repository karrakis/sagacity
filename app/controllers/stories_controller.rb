class StoriesController < ApplicationController
  before_action :set_story, only: %i[show edit update destroy]
  before_action -> { require_ownership!(@story) }, only: %i[edit update destroy]

  def index
    stories = current_user.stories.order(created_at: :desc)
    render inertia: "Stories/Index", props: { stories: serialize_stories(stories) }
  end

  def show
    chapters = @story.chapters.order(:position)
    render inertia: "Stories/Show", props: {
      story: serialize_story(@story),
      chapters: chapters.map { |c| serialize_chapter(c) },
      is_author: @story.user_id == current_user.id
    }
  end

  def new
    render inertia: "Stories/New"
  end

  def create
    story = current_user.stories.build(story_params)
    if story.save
      redirect_to story_path(story), notice: "Story created."
    else
      redirect_to new_story_path, inertia: { errors: story.errors.as_json }
    end
  end

  def edit
    render inertia: "Stories/Edit", props: { story: serialize_story(@story) }
  end

  def update
    if @story.update(story_params)
      redirect_to story_path(@story), notice: "Story updated."
    else
      redirect_to edit_story_path(@story), inertia: { errors: @story.errors.as_json }
    end
  end

  def destroy
    @story.destroy
    redirect_to stories_path, notice: "Story deleted."
  end

  private

  def set_story
    @story = Story.find(params[:id])
  end

  def story_params
    params.expect(story: %i[title synopsis status])
  end

  def serialize_story(story)
    {
      id: story.id,
      title: story.title,
      synopsis: story.synopsis,
      status: story.status,
      displayable_rating: story.displayable_rating,
      chapter_count: story.chapters.size,
      author: { id: story.user.id, name: story.user.name },
      created_at: story.created_at
    }
  end

  def serialize_stories(stories)
    stories.includes(:user, :chapters, :ratings).map { |s| serialize_story(s) }
  end

  def serialize_chapter(chapter)
    { id: chapter.id, title: chapter.title, position: chapter.position, status: chapter.status }
  end
end
