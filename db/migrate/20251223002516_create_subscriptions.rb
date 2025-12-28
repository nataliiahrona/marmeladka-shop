class CreateSubscriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :subscriptions do |t|
      t.string :email
      t.string :name
      t.string :phone
      t.text :message
      t.integer :status

      t.timestamps
    end
  end
end
