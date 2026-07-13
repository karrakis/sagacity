class FeedController < ApplicationController
  DISCOVERY_LIMIT = 20
  FOLLOWED_LIMIT = 30

  def index
    render inertia: "Feed/Index", props: {
      followed_stories: followed_stories,
      discovery_stories: discovery_stories
    }
  end

  private

  # Stories from authors the user follows, most recently published first
  def followed_stories
    followed_author_ids = current_user.following.select(:id)

    Story.final
         .where(user_id: followed_author_ids)
         .order(created_at: :desc)
         .limit(FOLLOWED_LIMIT)
         .includes(:user, :ratings)
         .map { |s| serialize_story(s) }
  end

  # Discovery feed: score = bayesian_average_rating * log(rating_count + 1)
  # Only stories with enough engagement surface here.
  # Rating visibility remains gated at 1000 votes on the UI side.
  def discovery_stories
    already_following_ids = current_user.following.select(:id)
    own_id = current_user.id

    # Exclude stories from followed authors (shown above) and own stories
    candidates = Story.final
                      .where.not(user_id: already_following_ids)
                      .where.not(user_id: own_id)
                      .includes(:user, :ratings)

    candidates
      .sort_by { |s| -discovery_score(s) }
      .first(DISCOVERY_LIMIT)
      .map { |s| serialize_story(s) }
  end

  # Bayesian average dampens scores for stories with few ratings.
  # C = global mean rating, m = minimum votes for confidence.
  def discovery_score(story)
    ratings = story.ratings
    n = ratings.size
    return 0.0 if n.zero?

    c = 3.0  # assumed global prior mean (midpoint of 1-5)
    m = 10   # minimum votes required for confidence

    bayesian_avg = ((m * c) + ratings.sum(:value).to_f) / (m + n)
    Math.log(n + 1) * bayesian_avg
  end

  def serialize_story(story)
    {
      id: story.id,
      title: story.title,
      synopsis: story.synopsis,
      displayable_rating: story.displayable_rating,
      chapter_count: story.chapters.size,
      author: { id: story.user.id, name: story.user.name },
      created_at: story.created_at
    }
  end
end
