class UserMailer < ApplicationMailer
  default from: "no-reply@example.com"

  def otp_email(user)
    @user = user
    mail(to: @user.email, subject: "Your OTP for Registration")
  end
end
