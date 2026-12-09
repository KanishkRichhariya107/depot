namespace :users do
  task :make_admin, [ :email ] => :environment do |task, args|
    email = args[:email]
    abort "email argument not given " if email.blank?
    user = User.find_by(email_address: email)
    abort "no user found with this email #{email}" unless user

    if user.admin?
       puts "#{user.email_address} is already an admin"
    else
      user.admin!
      puts "#{user.email_address} is now an admin "
    end
  end
end
