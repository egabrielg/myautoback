Feature: Update user - PUT /usuarios/{_id}

  Background:
    * url baseUrl
    * configure headers = { 'Content-Type': 'application/json' }
    * configure ssl = true

  Scenario: Actualizar usuario existente - success
    * def u = { nome: 'ToUpdate', email: karate.get('dataGenerator').randomEmail('upd'), password: 'Pwd1234' }
    Given path 'usuarios'
    And request u
    When method post
    Then status 201
    * def id = response._id

    * def update = { nome: 'Updated Name' }
    Given path 'usuarios', id
    And request update
    When method put
    Then status 200

    Given path 'usuarios', id
    When method get
    Then status 200
    And match response.nome == 'Updated Name'

  Scenario: Actualizar usuario inexistente - negative
    Given path 'usuarios', 'nonexistentid123'
    And request { nome: 'NoOne' }
    When method put
    Then status in [400, 404]
