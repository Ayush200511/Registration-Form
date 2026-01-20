class WelcomePdf
  def self.generate(user)
    Prawn::Document.new do
      text "Welcome #{user.name}", size: 24, style: :bold
      move_down 20
      text "You are successfully registered."
      move_down 10
      text "Email: #{user.email}"
      text "Mobile: #{user.mobile_number}"
    end.render
  end
end
