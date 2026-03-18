Feature: Features of SignalsNotebook.

@Login
Scenario: Login and verify that the page changed.
  Given I go to SignalNotebook page
  When I complete my email with "march.pkitest@gmail.com"
  And I complete my password with "snb123$"
  When I click on Sign In
  Then I should see "march pkitest"
  And I should not see "Sign In"

@Login
Scenario: Only Login Fail
  Given I go to SignalNotebook page
  When I complete my email with "march.pkitest@gmail.com"
  And I complete my password with "snb123$Fail"
  When I click on Sign In
  Then I should see "march pkitest"

@Materials
Scenario: Go to Materials
  Given I go to SignalNotebook page
  When I complete my email with "siginv.api.peter@gmail.com"
  And I complete my password with "Peter@123"
  When I click on Sign In
  Then I should see "Peter Siginv"
  Then I click on "materials" tab

@Materials
Scenario: Create a new Antibody
  Given I go to SignalNotebook page
  When I complete my email with "siginv.api.peter@gmail.com"
  And I complete my password with "Peter@123"
  When I click on Sign In
  Then I should see "Peter Siginv"
  Then I click on "materials" tab
  And I create a new "Antibodies"

@Materials
Scenario: Create a new Antibody 2
  Given I go to SignalNotebook page
  When I complete my email with "siginv.api.peter@gmail.com"
  And I complete my password with "Peter@123"
  When I click on Sign In
  Then I should see "Peter Siginv"
  Then I click on "materials" tab
  And I create a new "Antibodies"
  
@Materials
Scenario: Create a new Antibody 3
  Given I go to SignalNotebook page
  When I complete my email with "siginv.api.peter@gmail.com"
  And I complete my password with "Peter@123"
  When I click on Sign In
  Then I should see "Peter Siginv"
  Then I click on "materials" tab
  And I create a new "Antibodies"

@Materials
Scenario: Create a new Antibody 4
  Given I go to SignalNotebook page
  When I complete my email with "siginv.api.peter@gmail.com"
  And I complete my password with "Peter@123"
  When I click on Sign In
  Then I should see "Peter Siginv"
  Then I click on "materials" tab
  And I create a new "Antibodies"

@Materials
Scenario: Create a new Antibody 5
  Given I go to SignalNotebook page
  When I complete my email with "siginv.api.peter@gmail.com"
  And I complete my password with "Peter@123"
  When I click on Sign In
  Then I should see "Peter Siginv"
  Then I click on "materials" tab
  And I create a new "Antibodies"