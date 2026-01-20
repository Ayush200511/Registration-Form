class Admin::UsersController < ApplicationController
  def index
    @users = User.where(approved: false)
  end

  def update
    user = User.find(params[:id])
    user.update(approved: true)

    UserMailer.registration_success(user).deliver_now

    redirect_to admin_users_path, notice: "User approved"
  end
end
