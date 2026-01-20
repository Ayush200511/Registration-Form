class UsersController < ApplicationController
  def index
    @users = User.where(verified: true)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      UserMailer.email_otp(@user).deliver_now
      redirect_to verify_email_user_path(@user),
                  notice: "OTP sent to your email"
    else
      render :new
    end
  end

  def verify_email
    @user = User.find(params[:id])
  end

  def confirm_email
    @user = User.find(params[:id])

    if @user.email_otp_valid?(params[:otp])
      @user.update(verified: true)
      UserMailer.registration_success(@user).deliver_now
      redirect_to users_path, notice: "Email verified successfully"
    else
      flash.now[:alert] = "Invalid or expired OTP"
      render :verify_email
    end
  end

  private

  def user_params
    params.require(:user).permit(
      :name,
      :email,
      :mobile_number,
      :photo
    )
  end
end
