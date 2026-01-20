class User < ApplicationRecord
  has_one_attached :photo

  validates :name, :email, :mobile_number, presence: true
  validates :email, uniqueness: true

  before_create :generate_email_otp

  def generate_email_otp
    self.email_otp = rand(100000..999999).to_s
    self.otp_sent_at = Time.current
    self.verified = false
  end

  def email_otp_valid?(entered_otp)
    return false if otp_sent_at < 10.minutes.ago
    email_otp == entered_otp
  end
end
