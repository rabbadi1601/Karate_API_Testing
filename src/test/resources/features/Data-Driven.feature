Feature: Data-Driven API Testing - Create Posts
  Test creating multiple posts using data-driven approach

  Background:
    * url 'https://jsonplaceholder.typicode.com'
    * header Content-Type = 'application/json'

  Scenario Outline: Create a new post
    Given path 'posts'
    And request { title: '<title>', body: '<body>', userId: <userId> }
    When method post
    Then status 201
    And match response.title == '<title>'
    And match response.body == '<body>'
    And match response.userId == <userId>

    Examples:
      | title                | body                  | userId |
      | My First Post        | This is first post    | 1      |
      | Automation Testing   | Karate API test       | 2      |
      | JSONPlaceholder Demo | Data-driven feature   | 3      |