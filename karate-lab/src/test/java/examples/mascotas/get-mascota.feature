Feature: Consultar orden de mascota en PetStore
  Background:
    * url baseUrl
  @crearget @llamarScenario
  Scenario: Se trae datos de la Orden
    * call read('classpath:examples/mascotas/post-mascota.feature@crearpost')

    Given path 'store/order/' + orderId
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.47.1'
    When method get
    Then status 200
    And match response.id == orderId
    And match response.status == 'placed'
    And match response.complete == true
    And match response.petId == 1
    And match response.quantity == 0
    And print response