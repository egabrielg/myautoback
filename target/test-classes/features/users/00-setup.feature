Feature: Setup - health check

  Background:
* configure ssl = true

  Scenario: Service is reachable
    Given url baseUrl
    When method get
    Then status 200

    * print response
  # Validación flexible: acepta que el response tenga cualquier campo string
    And match response == { "#? _": "#string" }