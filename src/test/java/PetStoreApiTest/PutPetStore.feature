Feature: Actualizar una mascota

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }
  # Probando
  Scenario: Actualizar una mascota exitosamente
    Given path 'pet'
    And request
      """
      {
        "id": 999,
        "category": {
          "id": 1,
          "name": "razas pequeñas"
        },
        "name": "Bichón Maltés",
        "photoUrls": [],
        "tags": [],
        "status": "available"
      }
      """
    When method post
    Then status 200
    And match response.id == 999
    And match response.name == "Bichón Maltés"
    And match response.status == 'available'
    * print 'Mascota actualizada correctamente.'