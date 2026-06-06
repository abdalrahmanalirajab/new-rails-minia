class AddAddressToUsers < ActiveRecord::Migration[8.1]
  def change
    # Enforce database layer validation ensuring address cannot be blank
    add_column :users, :address, :string, null: false
  end
end