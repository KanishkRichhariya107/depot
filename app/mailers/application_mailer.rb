class ApplicationMailer < ActionMailer::Base
  SYSTEM_PROCESS_ID_HEADER = "X-SYSTEM-PROCESS-ID".freeze
  default from: "from@example.com", SYSTEM_PROCESS_ID_HEADER => -> { Process.pid.to_s }
  layout "mailer"
end
