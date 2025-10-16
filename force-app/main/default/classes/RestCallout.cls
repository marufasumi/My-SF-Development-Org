public with sharing class RestCallout {

  // Method to get the list all users

    public static HttpResponse getUsers(){
        // Preare a request
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://gorest.co.in/public/v2/users');
        request.setMethod('GET');

        // Prepare HTTP
        Http http = new Http();

        // Sent the request over the internet and receive the respone

      HttpResponse response =  http.send(request);

      // process the response
      if(response.getStatusCode()==200){
        String jsonString=response.getBody();
        System.debug(jsonString);
       // JSON.deserialize(jsonString, List<ContactRespone>.class); 
        // Create "ContactResponse" Wrapper class in this stage 
        // Observe the data we got in debug log and create the variable according to that
        // Use json.deserialize method to convert the json data into sObject
        List<ContactResponse> contactResponses =(List<ContactResponse>)JSON.deserialize(jsonString,List<ContactResponse>.class);

    // create a helper mrthod to process the respone
         processContact(contactResponses);
      }else{
        // Create an error log
      }

      return response;

    }

    public static void processContact (List<ContactResponse> contactResponses){
      List<Contact> contacts =new list<Contact>();
      for (ContactResponse conRes : contactResponses) {
        Contact con = new Contact();
        string [] names = conRes.name.split(' ');
        //con.FirstName =names[0];
        //con.LastName =names[1];
        con.FirstName = names.size() > 0 ? names[0] : '';
        con.LastName = names.size() > 1 ? names[1] : '';
        con.Email =conRes.email;
        con.gender__c = conRes.gender;
        con.Status__c =conRes.status;
        contacts.add(con);
        
      }
      insert contacts;
    
    }

    public static HttpResponse postUsers() {
      // Prepare a request
      HttpRequest request = new HttpRequest();
      request.setEndpoint('https://gorest.co.in/public/v2/users');
      request.setMethod('POST');
  
      // Post a single user
     // String body = '{"name":"Mighty-moose","gender":"male","email":"mighty.moose@example.com","status":"active"}';
     // request.setBody(body);
     // request.setHeader('Content-Type', 'application/json');

      // Post List of Contact
      // This website is not accepting a list they are accepting only one user
      // Get data and prepare it as JSON
      List<Contact> contacts = [SELECT Name,Email,gender__c, Status__c FROM Contact WHERE 
      gender__c!= Null AND Status__c !=NULL LIMIT 1 ];

     //List<Contactresponse> contactResponses =new List<ContactResponse>();
     ContactResponse conRes = new ContactResponse();
      for (Contact con : contacts) {
        //ContactResponse conRes = new ContactResponse();
        
        conRes.name=con.Name;
        conRes.email=con.Email;
        conRes.gender=con.gender__c;
        conRes.status =con.Status__c;
        //contactResponses.add(conRes);
      }

      string jsonString =json.serialize(conRes);
      request.setBody(jsonString);
      request.setHeader('Content-Type', 'application/json, charset=UTF-8');
  
      // Add your access token in the Authorization header with Bearer scheme
      // Get this access token from the website
      request.setHeader('Authorization', 'Bearer 1e013089a1c1dccc928383ca001cdbc7b5d094d927b24e2c0d63d81b865b4a95'); 
  
      // Prepare HTTP
      Http http = new Http();
  
      // Send the request over the internet and receive the response
      HttpResponse response = http.send(request);
  
      // Process the response
      if (response.getStatusCode() == 201) {
          String jsonStringNew = response.getBody();
          System.debug('Success: ' + jsonStringNew);
          
      } else {
          // Create an error log
          System.debug('Error: ' + response.getStatus() + ' - ' + response.getBody());
      }
  
      return response;
  }
  
 

   
}