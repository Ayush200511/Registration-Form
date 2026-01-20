class AddVerificationFieldsToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :mobile_otp, :string
    add_column :users, :email_otp, :string
    add_column :users, :otp_sent_at, :datetime
    add_column :users, :verified, :boolean, default: false
  end
end
