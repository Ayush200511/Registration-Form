class ChangeHobbiesToJsonInUsers < ActiveRecord::Migration[7.0]
  def change
    change_column :users, :hobbies, :json, default: []
  end
end
