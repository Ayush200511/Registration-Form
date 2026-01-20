class AddPasswordDigestToUsers < ActiveRecord::Migration[8.1]
  add_column :users, :password_digest, :string

end
