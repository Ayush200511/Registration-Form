class SmsService
  def self.send_otp(user)
    client = Twilio::REST::Client.new(
      Rails.application.credentials.dig(:twilio, :account_sid),
      Rails.application.credentials.dig(:twilio, :auth_token)
    )

    client.messages.create(
      from: Rails.application.credentials.dig(:twilio, :phone_number),
      to: "+91#{user.mobile_number}",
      body: "Your OTP is #{user.mobile_otp}"
    )
  end
end
