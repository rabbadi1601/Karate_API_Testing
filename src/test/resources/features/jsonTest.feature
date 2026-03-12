Feature: json feature Testing
#In Karate, triple quotes (""") are used to define a multi-line string literal.
#
#Anything between """ … """ is treated as a string,

  Scenario: json reader & parsing
    * def jsonobject =
    """
    [
    {"name" : "Raju",
      "city": "HNK",
      "age" : "35"
    },
      {"name" : "Kalpana",
      "city": "WGL",
      "age" : "32"
    }
    ]

    """
    * print jsonobject
    * print jsonobject[0]
    * print jsonobject[0].name + " ------> "+ jsonobject[1].city


  Scenario: complex json reader & parsing
    * def jsonobject =
    """
    {
    "menu":{
    "id": "file",
    "value":"File1",
     "popup": {
      "menuitem" : [
      {"value" : "New" ,"onclick" : "CreateNewDoc()"},
      {"value" : "Open" ,"onclick" : "OpenDoc()"},
      {"value" : "Closed" ,"onclick" : "ClosedDoc()"},
      ]
     }
    }
    }
    """

    * print jsonobject
    * print jsonobject.menu
    * print jsonobject.menu.id