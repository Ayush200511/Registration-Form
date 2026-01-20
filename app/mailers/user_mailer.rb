class UserMailer < ApplicationMailer
  default from: "no-reply@example.com"

  def email_otp(user)
    @user = user
    mail(to: @user.email, subject: "Your Email Verification OTP")
  end

  def registration_success(user)
    @user = user
    mail(to: @user.email, subject: "Registration Successful")
  end
end
