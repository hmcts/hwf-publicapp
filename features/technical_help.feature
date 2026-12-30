Feature: Technical help form

  @proof
  Scenario: An invalid email address is not accepted
    Given I am on the technical help page
    When I ask for help with the email address "not an email"
    Then I see the technical help error "Please enter a valid email address"

  @proof
  Scenario: Asking for help too many times
    Given I am on the technical help page
    When I ask for help 6 times
    Then I see the technical help error "You have asked for help too many times. Wait 10 minutes, then try again."

  @proof
  Scenario: Asking for help too many times in Welsh
    Given I am on the Welsh technical help page
    When I ask for help 6 times
    Then I see the technical help error "Rydych wedi gofyn am help gormod o weithiau. Arhoswch 10 munud, yna rhowch gynnig arall arni."
