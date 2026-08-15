#author: Vovikopan
  Feature: Medicenter User story 3
    Scenario: Add new specialist
      Given I open url "https://medicenter-qa2.vercel.app"
      Then I wait for element with xpath "//h1 [text()='Medical Center']" to be present
      When I click on element with xpath "//button[contains(text(),'Login')]"
      Then I wait for element with xpath "//a[contains(text(),'Back to home')]" to be present