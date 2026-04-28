class CreateCategoryContents < ActiveRecord::Migration[8.1]
  def change
    create_table :category_contents do |t|
      t.string :type
      t.references :category, null: false, foreign_key: true
      t.integer :preparation_time
      t.integer :cooking_time_hours
      t.integer :cooking_time_minutes
      t.integer :servings

      t.timestamps
    end
  end
end
