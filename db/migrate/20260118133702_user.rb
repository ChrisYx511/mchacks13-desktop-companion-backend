class User < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :name, :string
    add_column :users, :email, :string
    add_column :users, :status, :string
    add_column :users, :avatar_name, :string
  end
end
