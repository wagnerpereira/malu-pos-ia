class CreateMaluProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :malu_profiles do |t|
      t.string :assistant_name, null: false, default: "Malu"
      t.text :system_prompt, null: false
      t.string :model
      t.decimal :temperature, precision: 3, scale: 2, default: 0.3, null: false
      t.integer :max_tokens, default: 600, null: false

      t.timestamps
    end
  end
end
