class AddIndexes < ActiveRecord::Migration[8.1]
  def change
    add_index :properties, :price
    add_index :properties, :bedrooms
    add_index :properties, :property_type
    add_index :properties, [:price, :bedrooms, :property_type]
    add_index :watchlists, [:user_id, :property_id], unique: true
  end
end
