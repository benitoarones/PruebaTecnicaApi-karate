Feature: Gestión de Usuarios

  Background:
    * url baseUrl

  Scenario: 1. Obtener lista de todos los usuarios
    Given path 'usuarios'
    When method GET
    Then status 200
    And match response.usuarios == '#[]'

  Scenario: 2. Registrar un nuevo usuario
    * def emailRamdon = 'benito_' + java.util.UUID.randomUUID().toString().substring(0, 8) + '@test.com'
    Given path 'usuarios'
    And request { nome: "Benito Arones", email: "#(emailRamdon)", password: "123", administrador: "true" }
    When method POST
    Then status 201
    And match response.message == "Cadastro realizado com sucesso"

  Scenario: 3. Buscar un usuario específico por su ID
    * def emailRamdon = 'busqueda_' + java.util.UUID.randomUUID().toString().substring(0, 8) + '@test.com'
    Given path 'usuarios'
    And request { nome: "Usuario Busqueda", email: "#(emailRamdon)", password: "123", administrador: "true" }
    When method POST
    * def createdId = response._id

    Given path 'usuarios', createdId
    When method GET
    Then status 200
    And match response._id == createdId

  Scenario: 4. Actualizar la información de un usuario
    * def emailRamdon = 'edit_' + java.util.UUID.randomUUID().toString().substring(0, 8) + '@test.com'
    Given path 'usuarios'
    And request { nome: "Benito Original", email: "#(emailRamdon)", password: "123", administrador: "true" }
    When method POST
    * def idToEdit = response._id

    Given path 'usuarios', idToEdit
    And request { nome: "Benito Actualizado", email: "#(emailRamdon)", password: "new123", administrador: "true" }
    When method PUT
    Then status 200
    And match response.message == "Registro alterado com sucesso"

  Scenario: 5. Eliminar un usuario del sistema
    * def emailRamdon = 'del_' + java.util.UUID.randomUUID().toString().substring(0, 8) + '@test.com'
    Given path 'usuarios'
    And request { nome: "Benito Eliminar", email: "#(emailRamdon)", password: "123", administrador: "true" }
    When method POST
    * def idToDelete = response._id

    Given path 'usuarios', idToDelete
    When method DELETE
    Then status 200
    And match response.message == "Registro excluído com sucesso"