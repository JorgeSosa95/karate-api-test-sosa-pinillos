Feature: Obtener mascota por Id

  Background:
    * url 'https://petstore.swagger.io/v2'
    * header Accept = 'application/json'

  Scenario: Obtener mascota por id inexistente
    Given path 'pet', 999
    When method get
    Then status 404
    # And match response.id == 999
    * print 'Mascota NO encontrada'