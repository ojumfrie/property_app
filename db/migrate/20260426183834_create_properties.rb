class CreateProperties < ActiveRecord::Migration[8.1]
  def change
    create_table :properties do |t|
      t.string :title
      t.text :description
      t.integer :price
      t.integer :bedrooms
      t.string :property_type

      t.timestamps
    end
  end
end
