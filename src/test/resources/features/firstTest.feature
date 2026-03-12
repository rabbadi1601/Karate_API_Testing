Feature: Sample API Tests

  Scenario: Test Sample GET API
    Given url 'https://reqres.in/api/users?page=2'
    And header x-api-key = 'reqres_5a5352f3356a474a925b2c51b04e7a8a'
    When method GET
    Then status 200
    And  print response

  Scenario: Create User

    Given url 'https://reqres.in/api/users'
    And header x-api-key = 'reqres_5a5352f3356a474a925b2c51b04e7a8a'
    And request { name: 'Raju', job: 'QA Architect' }
    When method POST
    Then status 201
    And match response.name == 'Raju'

  Scenario: Get users list

    * url 'https://reqres.in'

    Given path 'api','users'
    And param page = 2
    And header x-api-key = 'reqres_5a5352f3356a474a925b2c51b04e7a8a'

    When method GET

    Then status 200
    * print response