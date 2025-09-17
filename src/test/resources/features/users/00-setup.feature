Feature: Setup - health check

  Background:
* configure ssl = true

  Scenario: Service is reachable
    Given url baseUrl
    When method get
    Then status 200

