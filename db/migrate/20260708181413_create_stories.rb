class CreateStories < ActiveRecord::Migration[8.1]
  def change
    create_table :stories do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.text :synopsis
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :stories, %i[user_id status]
  end
end
