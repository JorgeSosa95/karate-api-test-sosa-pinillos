Feature: Eliminar una mascota

  Background:
    * url 'https://petstore.swagger.io/v2'
    * header Content-Type = 'application/json'
    # * header Accept = 'application/json'

  Scenario: Eliminar una mascota existente

    # 1. Eliminar mascota con id=999
    Given path 'pet', 999
    When method delete
    Then status 200
    * print 'Mascota eliminada exitosamente'
