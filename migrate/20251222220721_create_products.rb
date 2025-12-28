class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.references :category, null: false, foreign_key: true
      t.string :name
      t.string :slug
      t.integer :price_cents
      t.integer :stock
      t.text :description
      t.string :image_url
      t.boolean :featured

      t.timestamps
    end
    add_index :products, :slug
  end
end
