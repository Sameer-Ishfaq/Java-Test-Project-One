Feature: Send a POST request to create a new spartan
  As an admin, i want to be able to create new spartans, so that they can be added to the existing database

  Background:
  Given i am authenticated

  @Happy
  Scenario Outline: Successful POST request
  When i send a POST request with the following details:
     """
     {
    "id": 5,
    "firstName": "<firstName>",
    "lastName": "<lastName>",
    "university": "<university>",
    "degree": "<degree>",
    "course": {
      "id": 0,
      "name": "<courseName>",
      "stream": {
        "id": 0,
        "name": "<streamName>",
        "courses": []
      },
      "streamId": 1,
      "trainer": "<trainer>",
      "startDate": "<startDate>",
      "endDate": "<endDate>",
      "spartans": []
    },
    "courseId": 1,
    "graduated": <graduated>
  }
    """
  Then i should be returned a 201 response code
    Examples:
    |firstName    |lastName   |university             |degree           |courseName       |streamName   |trainer    |startDate                |endDate                   |graduated  |
    |Johnny       |Smithers   |University of Oxford   |First Class      |Chemistry        |Engineering  |Nish       |2026-11-09T09:00:00.000Z | 2027-01-29T17:00:00.000Z |false      |
    |Janeta       |Woodhouse  |University of Cambridge|Upper Second     |Computer Science |Engineering  |Phil       |2026-11-09T09:00:00.000Z | 2027-03-29T17:00:00.000Z |true       |
    |Sameer       |Ishfaq     |University of Glasgow  |Lower Second     |AI & ML          |Business     |Cathy      |2026-09-05T09:00:00.000Z | 2026-12-14T17:00:00.000Z |true       |

  @Sad
  Scenario Outline: POST request to create a spartan with an already assigned id
    When i send a POST request with the following details:
              """
    {
        "id": <Id>,
        "firstName": "<firstName>",
        "lastName": "<lastName>",
        "university": "<university>",
        "degree": "<degree>",
        "course": {
          "id": <courseId>,
          "name": "<courseName>",
          "stream": {
            "id": <streamId>,
            "name": "<streamName>",
            "courses": ["<courseName>"]
          },
          "streamId": <streamId>,
          "trainer": "<trainer>",
          "startDate": "<startDate>",
          "endDate": "<endDate>",
          "spartans": ["<firstName> <lastName>"]
        },
        "courseId": <courseId>,
        "graduated": <graduated>
      }
    """
    Then i should be returned a 409 response code
    Examples:
      |Id          |firstName    |lastName   |university             |degree        |courseId         |courseName       |streamId     |streamName   |trainer    |startDate                |endDate                   |graduated  |
      |18          |Johnny       |Smithers   |University of Oxford   |First Class   |1                |Chemistry        |2            |Engineering  |Nish       |2026-11-09T09:00:00.000Z | 2027-01-29T17:00:00.000Z |False      |
      |19          |Janeta       |Woodhouse  |University of Cambridge|Higher Second |2                |Computer Science |2            |Engineering  |Phil       |2026-11-09T09:00:00.000Z | 2027-03-29T17:00:00.000Z |True       |
      |20          |Sameer       |Ishfaq     |University of Glasgow  |Lower Second  |3                |AI & ML          |1            |Data         |Cathy      |2026-09-05T09:00:00.000Z | 2026-12-14T17:00:00.000Z |True       |



  @Sad
  Scenario Outline: Missing input fields for POST request
  When i send a POST request with the following details:
    """
     {
    "id": 0,
    "lastName": "<lastName>",
    "university": "<university>",
    "course": {
      "id": 0,
      "name": "<courseName>",
      "stream": {
        "id": 0,
        "name": "<streamName>",
        "courses": []
      },
      "streamId": 0,
      "trainer": "<trainer>",
      "startDate": "<startDate>",
      "endDate": "<endDate>",
      "spartans": []
    },
    "courseId": 0,
    "graduated": <graduated>
  }
    """
  Then i should be returned a 400 response code
    Examples:
      |lastName   |university             |courseName       |streamName   |trainer    |startDate                |endDate                   |graduated  |
      |Smithers   |University of Oxford   |Chemistry        |Engineering  |Nish       |2026-11-09T09:00:00.000Z | 2027-01-29T17:00:00.000Z |False      |
      |Woodhouse  |University of Cambridge|Computer Science |Engineering  |Phil       |2026-11-09T09:00:00.000Z | 2027-03-29T17:00:00.000Z |True       |
      |Ishfaq     |University of Glasgow  |AI & ML          |Data         |Cathy      |2026-09-05T09:00:00.000Z | 2026-12-14T17:00:00.000Z |True       |

    Scenario Outline:
      When i send a POST request with an invalid numerical <Id>
      Then i should be returned a 405 response code
      Examples:
        |Id          |
        |-3          |
        |123456      |