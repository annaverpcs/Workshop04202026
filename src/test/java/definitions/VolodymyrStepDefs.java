package definitions;

import io.cucumber.java.PendingException;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;

import static org.assertj.core.api.Assertions.assertThat;
import static support.TestContext.getDriver;

public class VolodymyrStepDefs {
    @Given("Volodymyr launch {string}")
    public void volodymyrLaunch(String sApplicationName) {
        // Write code here that turns the phrase above into concrete actions
        getDriver().get(xPathLibrary.sMedicenterV2URL);

        switch (sApplicationName){
            case "sMedicenterV2URL":
                getDriver().get(xPathLibrary.sMedicenterV2URL);
                break;
            case "sMedicenterV1URL":
                getDriver().get(xPathLibrary.sMedicenterV1URL);
                break;
            case "Google":
                getDriver(). get(xPathLibrary.sGoogleURL);
                break;
            case "Target Url":
                     getDriver().get(xPathLibrary.sTargetURL);
                     break;
            default:
               System.out.println("There is no such URL.Double check please!");

        }
    }

    @Then("Volodymyr page title is {string}")
    public void volodymyrPageTitleIs(String sPageTitle) {
        // Write code here that turns the phrase above into concrete actions
        assertThat(getDriver().getTitle().contains(sPageTitle));
    }

    @And("Volodymyr wait for {string} text")
    public void volodymyrWaitForText(String sXpath) {
        // Write code here that turns the phrase above into concrete actions
        new WebDriverWait(getDriver(), Duration.ofSeconds(20)).until(ExpectedConditions.presenceOfElementLocated(By.xpath(sXpath)));
    }

    @Then("Volodymyr click on {string} button")
    public void volodymyrClickOnButton(String sButtonName) {
        // Write code here that turns the phrase above into concrete actions
       switch(sButtonName) {
           case"Login":
               getDriver().findElement(By.xpath(xPathLibrary.sLoginButton)).click();
           break;
           default:
               System.out.println("There is no such button on this page.Please double check ");

       }
    }
}
