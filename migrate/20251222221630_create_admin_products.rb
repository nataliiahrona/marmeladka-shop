class CreateAdminProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :admin_products do |t|
      t.references :category, null: false, foreign_key: true
      t.string :name
      t.string :slug
      t.integer :price_cents
      t.integer :stock
      t.text :description
      t.boolean :featured
      t.string :image_url

      t.timestamps
    end
  end
end
