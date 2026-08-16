#Author : Volodymyr
  #testing purposes
  #Fumctional test set for user story 1
  Feature: Medicenter User story 1

    Scenario Outline: User can login with valid email and corresponding password.
      Given I open url "https://medicenter-qa2.vercel.app"
      Then I wait for element with xpath "//h1[contains(text(),'Medical Center')]" to be present
      Then I click on element with xpath "//button[contains(text(),'Login')]"
      And I wait for element with xpath "//a[contains(text(),'Back to home')]" to be present
      Then I type <text> into element with xpath "//label[contains(text(),'Email address')]/../input"
      Then I type <text1> into element with xpath "//label[contains(text(),'Your Password')]/../input"
      Then I click on element with xpath "//button[contains(text(),'Sign in')]"
      And I wait for 9 sec
      Then I click on element with xpath "//button[2]"
      And I wait for element with xpath "//h1[contains(text(),'Medical Center')]" to be present

      Examples:
        | text                    | text1     |
        | "patientpcs1@gmail.com" | "abc123"  |
        | "patientpcs1@gmail.com" | "abc123"  |
        | "pmail.comm"            | "abc1234" |

