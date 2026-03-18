
Given("I go to SignalNotebook page") do
  visit "/"
  sleep 5
end

When("I complete my email with {string}") do |string|
  fill_in "username", with: string
end

And("I complete my password with {string}") do |string|
  fill_in "password", with: string
end

When("I click on Sign In") do
  expect(page).to have_xpath("//button[contains(.,'Sign In')]")
  page.find(:xpath, '//span[contains(text(),"Sign In")]/..').click
  sleep 5
end

Then("I should see {string}") do |string|
  #page.should have_content(string)
  #A veces concatena contenidos inesperadamente
  page.should have_content(string, wait: 5)
end

And("I should not see {string}") do |string|
  # Observacion
  page.should_not have_content(string, wait: 5)
end

Then("I click on {string} tab") do |string|
  path = "//div/a[@id='#txt#']"
  path = path.sub('#txt#',string)
  page.find(:xpath, path).click
  sleep 5
end

And("I create a new {string}") do |string|
  dropdown = "//button[@id='secondary-nav-dropdown']"
  page.find(:xpath, dropdown).click
  option = "//div[@class='dropdown-menu show']/a[contains(.,'#txt#')]"
  option = option.sub('#txt#',string)
  option_disabled = "//div[@class='dropdown-menu show']/a[@class='dropdown-item disabled'][contains(.,'#txt#')]"
  option_disabled = option_disabled.sub('#txt#',string)

  if page.find(:xpath, option_disabled)
    page.find(:xpath, dropdown).click
  else
    page.find(:xpath, option).click
  end

  page.find(:xpath, "//button[@id='create-dropdown']").click
  page.find(:xpath, "//div[@class='dropdown-menu show dropdown-menu-right']/a[@class='dropdown-item'][1]").click
  sleep 5
end
=begin
When("I fill the fields for a new Antibody with {field1}, {field2}, {field3}, {field4}") do |field1, field2, field3, field4|
  
end

And("I click on Save") do

end

Then("I should see the antobody name "a"") do

end

When I fill the fields for a new Antibody with "a", "b", "c", "d"
  And I click on Save
  Then I should see the antobody name "a"

=end