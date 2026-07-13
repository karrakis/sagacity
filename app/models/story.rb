class Story < ApplicationRecord
  belongs_to :user

  has_many :chapters, -> { order(position: :asc) }, dependent: :destroy
  has_many :saved_stories, dependent: :destroy
  has_many :savers, through: :saved_stories, source: :user
  has_many :ratings, dependent: :destroy

  enum :status, { draft: 0, final: 1 }

  validates :title, presence: true, length: { maximum: 255 }
  validates :status, presence: true
  validate :cannot_unfinalize

  # Returns average rating as a Float, or nil if hidden (< 1000 votes)
  def displayable_rating
    return nil unless final?
    return nil if ratings.count < 1000

    ratings.average(:value)&.to_f
  end

  # Always available internally (for algorithmic use)
  def average_rating
    ratings.average(:value)&.to_f
  end

  private

  def cannot_unfinalize
    return unless status_changed? && status_was == "final" && draft?

    errors.add(:status, "cannot be changed back to draft once finalized")
  end
end
