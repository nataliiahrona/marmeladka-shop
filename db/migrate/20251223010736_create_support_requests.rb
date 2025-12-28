class CreateSupportRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :support_requests do |t|
      t.string :kind, null: false
      t.string :name, null: false
      t.string :contact, null: false
      t.text :message, null: false
      t.integer :status, null: false, default: 0
      t.timestamps
    end
  end
end
