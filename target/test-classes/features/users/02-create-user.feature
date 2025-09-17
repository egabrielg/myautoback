Feature: Create user - POST /usuarios

  Background:
    * url baseUrl
    * configure headers = { 'Content-Type': 'application/json' }
    * configure ssl = true

  Scenario: Registrar nuevo usuario con datos válidos
    * def user = { nome: 'QA Auto', email: karate.get('dataGenerator').randomEmail('user'), password: 'Passw0rd!' }
    Given path 'usuarios'
    And request user
    When method post
    Then status 201
    And match response._id == '#string'
    * def createdId = response._id
    * print 'createdId:', createdId

  Scenario: Intentar registrar usuario con email ya existente - negative
    * def existing = { nome: 'Existing', email: 'duplicate@example.com', password: 'whatever' }
    Given path 'usuarios'
    And request existing
    When method post
    Then status 201
    # Re-intento con mismo email
    Given path 'usuarios'
    And request existing
    When method post
    Then status in [400, 409]