class CreateDescriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :descriptions do |t|
      t.text :content, null: false
      t.string :locale, null: false

      t.references :describable,
                   polymorphic: true,
                   null: false

      t.timestamps
    end

    add_index :descriptions, [:describable_type, :describable_id]
    add_index :descriptions, :locale

    # ensures only one description per locale per object
    add_index :descriptions,
              [:describable_type, :describable_id, :locale],
              unique: true,
              name: "index_descriptions_on_describable_and_locale"
  end
end
