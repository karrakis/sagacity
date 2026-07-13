class CreateSavedStories < ActiveRecord::Migration[8.1]
  def change
    create_table :saved_stories do |t|
      t.references :user, null: false, foreign_key: true
      t.references :story, null: false, foreign_key: true

      t.timestamps
    end

    add_index :saved_stories, %i[user_id story_id], unique: true
  end
end
