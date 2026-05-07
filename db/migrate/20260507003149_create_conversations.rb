class CreateConversations < ActiveRecord::Migration[8.1]
  def change
    create_table :conversations do |t|
      t.string :session_token, null: false
      t.string :beneficiary_name
      t.datetime :started_at, null: false
      t.datetime :ended_at
      t.string :resolution
      t.string :location_city
      t.string :location_state
      t.boolean :user_satisfied
      t.references :sector, null: true, foreign_key: true

      t.timestamps
    end

    add_index :conversations, :session_token, unique: true
    add_index :conversations, :resolution
    add_index :conversations, :started_at
  end
end
