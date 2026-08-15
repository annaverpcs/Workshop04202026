#author
  #Selenium WebDriver practice
Feature: Medicenter User story 3
  Scenario Outline: Add new specialist
    Given Volodymyr launch "Medicenter V2 URL"
#Given Anna Launch "Whatever"
    Then Volodymyr page title is "Medicenter"
    And Volodymyr wait for "//h1[contains(text(),'Medical Center')]" text
    Then I wait for 3 sec
    Then Volodymyr click on "Login" button
    And Volodymyr wait for "//a[contains(text(), 'Back to home')]" text
