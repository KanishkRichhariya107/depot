class AddRoleToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :role, :string
    add_check_constraint :users, "role IN ('user', 'admin')", name: "user_role_check"
  end
end
