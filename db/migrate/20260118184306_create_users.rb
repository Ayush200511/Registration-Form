class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.date :date_of_birth
      t.integer :age
      t.string :gender
      t.text :hobbies
      t.text :bio

      t.timestamps
    end
  end
end
