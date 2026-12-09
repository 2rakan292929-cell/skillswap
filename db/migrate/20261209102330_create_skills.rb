class CreateSkills < ActiveRecord::Migration[8.1]
  def change
    create_table :skills do |t|
      t.string :title
      t.text :description
      t.string :category
      t.string :skill_type
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
