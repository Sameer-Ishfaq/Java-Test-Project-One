package com.sparta.steps;

import io.cucumber.java.PendingException;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.restassured.RestAssured;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;
import org.hamcrest.Matchers;

import static org.hamcrest.MatcherAssert.assertThat;

public class PostSpartanDetailsSteps {
    private SharedAuthStep auth;
    public PostSpartanDetailsSteps(SharedAuthStep auth){

        this.auth = auth;
    }
    private String BASE_URI = "https://spartaacademyapi20240530152521.azurewebsites.net/api/Spartans";
    private RequestSpecification request = RestAssured
            .given()
            .header("Accept", "/json")
            .baseUri(BASE_URI);

    private Response response;
//    private String body = """
//            {
//               "id": 0,
//               "firstname": "%s",
//               "lastname": "%s",
//               "university": "%s",
//               "degree": "%s",
//               "course": {
//               "id": 0,
//               "name": "%s",
//               "stream": {
//               "id": 0,
//               "name": "%s",
//               "courses": []
//               },
//               "streamId": 0,
//               "trainer": "%s",
//               "startDate": "%s",
//               "endDate": "%s",
//               "spartans": []
//               },
//               "courseId": 0,
//               "graduated": "%s"
//            }
//            """;

    @When("i send a POST request with the following details:")
    public void iSendAPOSTRequestWithTheFollowingDetails(String body) {
    //   System.out.println(auth.getToken());
        response = request
                .header("Authorization","Bearer " + auth.getToken())
                .contentType("application/json")
                .body(body)
                .when()
                .post()
                .thenReturn();
        System.out.println(response.asPrettyString());


    }

    @When("i send a POST request with an invalid numerical {int}")
    public void iSendAPOSTRequestWithAnInvalidNumericalId(int invalidId) {
        response = request
                .header("Authorization","Bearer " + auth.getToken())
                .contentType("application/json")
                .when()
                .post("/" + invalidId)
                .thenReturn();
        System.out.println(response.asPrettyString());

    }

    @Then("i should be returned a {int} response code")
    public void iShouldBeReturnedAResponseCode(int responseCode) {
        assertThat(response.statusCode(), Matchers.is(responseCode));
    }
}
