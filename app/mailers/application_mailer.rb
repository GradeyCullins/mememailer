class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("MEMEMAILER_FROM", "noreply@gradeycullins.com")
  layout "mailer"
end
