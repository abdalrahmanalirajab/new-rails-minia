class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.date :DOB
      t.string :email
      t.string :phone_number

      t.timestamps
    end

    # Wrap the arguments in parentheses to clarify the options hash for Rails 8
    add_index(:users, :email, unique: true)
  end
end