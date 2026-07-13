class Chapter < ApplicationRecord
  belongs_to :story

  has_many :inline_comments, dependent: :destroy

  enum :status, { draft: 0, final: 1 }

  validates :title, presence: true, length: { maximum: 255 }
  validates :position, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: false
  validates :status, presence: true

  before_validation :set_position, on: :create

  private

  def set_position
    return unless story

    self.position ||= (story.chapters.maximum(:position) || -1) + 1
  end
end
