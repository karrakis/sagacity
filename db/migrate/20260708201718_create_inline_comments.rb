class CreateInlineComments < ActiveRecord::Migration[8.1]
  def change
    create_table :inline_comments do |t|
      t.references :user, null: false, foreign_key: true
      t.references :chapter, null: false, foreign_key: true
      t.string :anchor
      t.text :body

      t.timestamps
    end
  end
end
