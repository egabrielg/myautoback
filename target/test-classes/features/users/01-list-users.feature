Feature: List users - GET /usuarios

  Background:
    * url baseUrl
    * configure headers = { 'Content-Type': 'application/json' }
    * configure ssl = true

  Scenario: Listar todos los usuarios - success
    Given path 'usuarios'
    When method get
    Then status 200
    And match response contains { usuarios: '#[]' }

  Scenario: Listar usuarios con query inválida - negative
    Given path 'usuarios'
    And param page = 'not-a-number'
    When method get
    Then status in [400, 422]
