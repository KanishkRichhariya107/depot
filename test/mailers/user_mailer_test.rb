require "test_helper"

class UserMailerTest < ActionMailer::TestCase
  test "welcome_email" do
    user = users(:one)
    mail = UserMailer.with(user: user).welcome_email
    assert_equal [ user.email_address ], mail.to
    assert_match user.name, mail.body.encoded
  end
end
