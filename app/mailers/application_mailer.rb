class ApplicationMailer < ActionMailer::Base
  default from: "from@example.com", "X-SYSTEM-PROCESS-ID" => -> { Process.pid.to_s }
  layout "mailer"
end
