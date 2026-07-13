require 'rails_helper'

RSpec.describe Chapter, type: :model do
  subject(:chapter) { build(:chapter) }

  describe "associations" do
    it { is_expected.to belong_to(:story) }
    it { is_expected.to have_many(:inline_comments).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_length_of(:title).is_at_most(255) }
    it { is_expected.to validate_numericality_of(:position).only_integer.is_greater_than_or_equal_to(0) }
  end

  describe "enums" do
    it { is_expected.to define_enum_for(:status).with_values(draft: 0, final: 1) }
  end

  describe "position auto-assignment" do
    let(:story) { create(:story) }

    it "assigns position 0 to the first chapter" do
      chapter = create(:chapter, story: story)
      expect(chapter.position).to eq(0)
    end

    it "increments position for subsequent chapters" do
      create(:chapter, story: story)
      create(:chapter, story: story)
      third = create(:chapter, story: story)
      expect(third.position).to eq(2)
    end

    it "does not override an explicitly set position" do
      chapter = create(:chapter, story: story, position: 10)
      expect(chapter.position).to eq(10)
    end
  end
end
