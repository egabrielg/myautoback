Feature: Delete user - DELETE /usuarios/{_id}

  Background:
    * url baseUrl
    * configure headers = { 'Content-Type': 'application/json' }
    * configure ssl = true

  Scenario: Eliminar usuario existente - success
    * def u = { nome: 'ToDelete', email: karate.get('dataGenerator').randomEmail('del'), password: 'PwdDel!' }
    Given path 'usuarios'
    And request u
    When method post
    Then status 201
    * def id = response._id

    Given path 'usuarios', id
    When method delete
    Then status 200

    Given path 'usuarios', id
    When method get
    Then status in [400, 404]

    * print response
  # Validación flexible: acepta que el response tenga cualquier campo string
    And match response == { "#? _": "#string" }

  Scenario: Eliminar usuario inexistente - negative
    Given path 'usuarios', 'nonexistentid123'
    When method delete
    Then status in [400, 404]
    * print response
  # Validación flexible: acepta que el response tenga cualquier campo string
    And match response == { "#? _": "#string" }
