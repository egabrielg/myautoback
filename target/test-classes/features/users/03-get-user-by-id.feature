Feature: Get user by ID - GET /usuarios/{_id}

  Background:
    * url baseUrl
    * configure headers = { 'Content-Type': 'application/json' }
    * configure ssl = true

  Scenario: Obtener usuario por ID - success (crea resource temporalmente)
    * def newUser = { nome: 'QA Get', email: karate.get('dataGenerator').randomEmail('get'), password: 'Pass123!' }
    Given path 'usuarios'
    And request newUser
    When method post
    Then status 201
    * def id = response._id

    Given path 'usuarios', id
    When method get
    Then status 200
    And match response == read('classpath:data/usuario-schema.json')

  Scenario: Obtener usuario que no existe - negative
    Given path 'usuarios', '000000000000000000000000'
    When method get
    Then status in [400, 404]
