Feature: Casos negativos en la API de usuarios

  Background:
    * url baseUrl
    * def userUtils = call read('classpath:utils/userUtils.js')

  @negativo
  Scenario: No registrar usuario sin campos obligatorios
    Given path 'usuarios'
    And request { nome: "", email: "", password: "", administrador: "false" }
    When method post
    Then status 400
    And match response.message contains "nome é obrigatório"

  @negativo
  Scenario: No registrar usuario duplicado
    * def newUser = userUtils.generateUser()
    Given path 'usuarios'
    And request newUser
    When method post
    Then status 201

    Given path 'usuarios'
    And request newUser
    When method post
    Then status 400
    And match response.message contains "Este email já está sendo usado"

  @negativo
  Scenario: Buscar usuario con ID inexistente
    Given path 'usuarios', '000000000000000000000000'
    When method get
    Then status 400
    And match response.message contains "Usuário não encontrado"

  @negativo
  Scenario: Actualizar usuario con ID inválido
    Given path 'usuarios', '000000000000000000000000'
    And request { nome: "Test", email: "test@test.com", password: "123", administrador: "false" }
    When method put
    Then status 400
    And match response.message contains "Registro não encontrado"

  @negativo
  Scenario: Eliminar usuario con ID inválido
    Given path 'usuarios', '000000000000000000000000'
    When method delete
    Then status 200
    And match response.message contains "Nenhum registro excluído"
