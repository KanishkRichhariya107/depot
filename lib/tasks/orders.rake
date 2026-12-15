namespace :orders do
  desc "Email every user a summary of all their orders"
  task send_summary: :environment do
    users = User.where(id: Order.select(:user_id))

    users.find_each do |user|
      OrderMailer.summary(user).deliver_now
      puts "Sent to #{user.email_address}"
    rescue StandardError => e
      puts "Failed for #{user.email_address}: #{e.message}"
    end
  end
end
