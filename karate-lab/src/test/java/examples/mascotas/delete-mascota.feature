Feature: Eliminar orden de mascota en PetStore
  Background: Precondiciones
    * call read('classpath:examples/mascotas/post-mascota.feature@crearpost')
    * url baseUrl

  @eliminar @llamarScenario
  Scenario: Se elimina la orden creada
    Given path 'store/order/' + orderId
    When method delete
    Then status 200
    And print response
    And match response.code == 200
    And print 'La orden eliminada es:', orderId

  @crearget @llamarScenario
  Scenario:  Se valida que la orden fue eliminada
    Given path 'store/order/' + orderId
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.47.1'
    When method get
    Then status 404
    And print response
    And print 'La orden:', orderId, ' no existe'
