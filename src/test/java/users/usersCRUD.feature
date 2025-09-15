Feature: CRUD de usuarios en ServeRest

  Background:
    * url baseUrl
    * def userUtils = call read('classpath:utils/userUtils.js')

  Scenario: Listar todos los usuarios
    Given path 'usuarios'
    When method get
    Then status 200
    And match response == { usuarios: '#[]', quantidade: '#number' }

  Scenario: Registrar un nuevo usuario con datos válidos
    * def newUser = userUtils.generateUser()
    Given path 'usuarios'
    And request newUser
    When method post
    Then status 201
    And match response contains { message: "Cadastro realizado com sucesso" }
    And match response._id != null
    * def createdId = response._id

  Scenario: Buscar usuario por ID existente
    * def newUser = userUtils.generateUser()
    Given path 'usuarios'
    And request newUser
    When method post
    Then status 201
    * def userId = response._id

    Given path 'usuarios', userId
    When method get
    Then status 200
    And match response contains { nome: newUser.nome, email: newUser.email }

  Scenario: Actualizar información de un usuario existente
    * def newUser = userUtils.generateUser()
    Given path 'usuarios'
    And request newUser
    When method post
    Then status 201
    * def userId = response._id

    Given path 'usuarios', userId
    And request { nome: "Usuario Actualizado", email: newUser.email, password: "12345", administrador: "true" }
    When method put
    Then status 200
    And match response.message == "Registro alterado com sucesso"

  Scenario: Eliminar un usuario existente
    * def newUser = userUtils.generateUser()
    Given path 'usuarios'
    And request newUser
    When method post
    Then status 201
    * def userId = response._id

    Given path 'usuarios', userId
    When method delete
    Then status 200
    And match response.message == "Registro excluído com sucesso"
