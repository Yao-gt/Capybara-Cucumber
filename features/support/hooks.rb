After do |scenario|
  scenario_name = scenario.name.gsub /[^\w\-]/, ' '
  date = Time.now.strftime("%Y-%m-%d")
  hour = Time.now.strftime("%H-%M-%S")
  if scenario.failed?
    screenshot_path = './screenshots/scenario_failed/' + date + '/' + scenario_name + ' - ' + hour + '.png'
  else
    screenshot_path = './screenshots/scenario_success/' + date + '/' + scenario_name + ' - ' + hour + '.png'
  end
  path = page.save_screenshot(screenshot_path)
  Allure.add_attachment(name: scenario_name, source: File.open(path), type: Allure::ContentType::PNG, test_case: false)
end
