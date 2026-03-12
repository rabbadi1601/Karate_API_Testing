Feature: Validate json data

  Scenario: Verify JSON read
    * def posts = read('classpath:data/posts.json')
    * print posts