class InlineComment < ApplicationRecord
  belongs_to :user
  belongs_to :chapter

  validates :body, presence: true
  validates :anchor, presence: true

  # Readers can only comment on chapters of final stories
  validate :story_must_be_final

  private

  def story_must_be_final
    return if chapter.nil?
    return if chapter.story&.final?

    errors.add(:base, "can only comment on chapters of finalized stories")
  end
end
