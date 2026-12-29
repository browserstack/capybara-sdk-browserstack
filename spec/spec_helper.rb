require 'capybara/rspec'
require 'selenium-webdriver'

# The BrowserStack SDK intercepts Selenium::WebDriver::Remote::Driver creation and
# supplies the hub URL and capabilities from browserstack.yml. The Chrome options
# below are a placeholder; the SDK overrides them per platform.
Capybara.register_driver :browserstack do |app|
  Capybara::Selenium::Driver.new(app, browser: :remote, options: Selenium::WebDriver::Options.chrome)
end

Capybara.default_driver = :browserstack
Capybara.run_server = false
Capybara.default_max_wait_time = 10
