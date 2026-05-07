class CreateKnowledgeArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :knowledge_articles do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.text :summary
      t.text :content, null: false
      t.string :category, null: false
      t.string :tags
      t.boolean :published, default: true, null: false
      t.integer :views_count, default: 0, null: false

      t.timestamps
    end

    add_index :knowledge_articles, :slug, unique: true
    add_index :knowledge_articles, :category
  end
end
