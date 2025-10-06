Feature: Crear orden de mascota en PetStore
  Background:
    * url baseUrl
  @crearpost
  Scenario: Se crea orden de mascota y se valida respuesta
    Given path 'store/order/'
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.47.1'
    And request
      """
      {
        "id": 12,
        "petId": 1,
        "quantity": 0,
        "shipDate": "2025-10-05T17:25:03.012Z",
        "status": "placed",
        "complete": true
      }
      """
    When method post
    Then status 200
    And print response
    * def idCrearOrder = response.id