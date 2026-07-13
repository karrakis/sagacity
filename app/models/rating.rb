class Rating < ApplicationRecord
  belongs_to :user
  belongs_to :story

  validates :value, presence: true,
                    numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
  validates :story_id, uniqueness: { scope: :user_id, message: "already rated" }
  validate :story_must_be_final
  validate :cannot_rate_own_story

  private

  def story_must_be_final
    return if story&.final?

    errors.add(:story, "must be finalized before it can be rated")
  end

  def cannot_rate_own_story
    return if story.nil? || user.nil?
    return unless story.user_id == user_id

    errors.add(:base, "cannot rate your own story")
  end
end
