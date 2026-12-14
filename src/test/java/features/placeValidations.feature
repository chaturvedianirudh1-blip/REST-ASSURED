Feature: Validating Place APIs

Scenario Outline: Verify if the place is successfully added using AddPlace API 
        Given Add Place Payload with "<name>" "<language>" "<address>" # column name syntax 
        When User calls "AddPlaceAPI" with "POST" Http request
        Then the api call is successfull with the status code 200
        And "status" in response body is "OK"
        And "scope" in response body is "APP"
        And verify place_Id created maps to "<name>" using "GetPlaceAPI"
        
 Examples:
:
        | name            | language | address   |
        | Anirudhs House  | English  | Wakad     |
   #     | Unnatis House   | French	 | Hinjewadi |
   
   Example: Verify if Delete Place functionality is working
         Given DeletePlace Payload
         When User calls "DeletePlaceAPI" with "POST" Http request
         Then the api call is successfull with the status code 200
         And "status" in response body is "OK"


        
        

