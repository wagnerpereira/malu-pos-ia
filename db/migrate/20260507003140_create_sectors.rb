class CreateSectors < ActiveRecord::Migration[8.1]
  def change
    create_table :sectors do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.string :contact_email
      t.string :contact_phone
      t.string :business_hours
      t.text :keywords
      t.boolean :active, default: true, null: false

      t.timestamps
    end

    add_index :sectors, :name, unique: true
    add_index :sectors, :slug, unique: true
  end
end
