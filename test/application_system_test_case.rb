require "test_helper"
Capybara::Selenium::Driver::ChromeDriver.prepend(Module.new do
  def execute_cdp(cmd, **args)
    super
  rescue Selenium::WebDriver::Error::InvalidArgumentError
    raise unless cmd == "Storage.clearDataForOrigin"
  end
end)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
