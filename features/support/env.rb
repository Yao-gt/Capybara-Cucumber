require 'rspec'
require 'capybara/cucumber'
require 'selenium-webdriver'
require 'pry'
require 'allure-cucumber'

Capybara.register_driver :remote_chrome do |app|
  Capybara::Selenium::Driver.new(app,
 browser: :chrome, url: "http://0.0.0.0:4444/wd/hub")
end

Capybara.configure do |config|
  config.run_server = false
  config.default_driver = :remote_chrome
  #config.app_host = 'https://edwinqa.elements-qa.scienceaccelerated.com/'
  config.app_host = 'https://pkiautoinventory.signalsnotebook-dev.perkinelmercloud.net/'
end

