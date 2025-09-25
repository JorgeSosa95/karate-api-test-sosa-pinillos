Feature: Crear una nueva mascota

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }

  Scenario: Crear una mascota exitosamente
    Given path 'pet'
    And request
      """
      {
        "id": 999,
        "category": {
          "id": 1,
          "name": "razas pequeñas"
        },
        "name": "Chihuahua",
        "photoUrls": [],
        "tags": [],
        "status": "sold"
      }
      """


    When method post
    Then status 200
    * def petId = response.id
    * print 'Mascota creada con id: ', petId