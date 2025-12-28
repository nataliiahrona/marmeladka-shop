class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :customer_name
      t.string :phone
      t.string :address
      t.integer :status
      t.integer :total_cents

      t.timestamps
    end
  end
end
