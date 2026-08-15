#Volodymyr
#Test cases for user story 3
  Feature: User story 3
    Scenario: Add new specialist
      Given I open url "https://medicenter-qa2.vercel.app/"
      Then I wait for element with xpath "//h1[contains(text(),'Medical Center')]" to be present
      Then I click on element with xpath "//button[contains(text(),'Login')]"
      And I wait for element with xpath "//a[text()='Back to home']" to be present
      Then I type "administrator1@gmail.com" into element with xpath "//input[@id='email']"
