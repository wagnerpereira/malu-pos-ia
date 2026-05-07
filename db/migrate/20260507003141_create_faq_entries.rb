class CreateFaqEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :faq_entries do |t|
      t.string :question, null: false
      t.text :answer, null: false
      t.string :category, null: false
      t.integer :position, default: 0, null: false
      t.boolean :published, default: true, null: false
      t.integer :helpful_count, default: 0, null: false

      t.timestamps
    end

    add_index :faq_entries, :category
    add_index :faq_entries, :published
  end
end
