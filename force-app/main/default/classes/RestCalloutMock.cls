public with sharing class RestCalloutMock implements HttpCalloutMock{
    public HttpResponse respond(HttpRequest request){
        if(request.getEndpoint()=='https://gorest.co.in/public/v2/users'&& request.getMethod()=='GET'){

            HttpResponse response = new HttpResponse();
            response.setStatusCode(200);
           // response.setBody('[{ "id": 7017882, "name": "Gati Test, "email": "gati_shah@stokes.test", "gender": "male","status": "active}]' );

           response.setBody('[{"id": 7017882, "name": "Gati Test", "email": "gati_shah@stokes.test", "gender": "male", "status": "active"}]');

            response.setStatus('OK');
            return response;

        }else if(request.getEndpoint()=='https://gorest.co.in/public/v2/users'&& request.getMethod()=='POST'){

            HttpResponse response = new HttpResponse();
            response.setStatusCode(201);
            // response.setBody('[{ "id": 7017882, "name": "Gati Test, "email": "gati_shah@stokes.test", "gender": "male","status": "active}]' );

            response.setBody('[{"id": 7017882, "name": "Gati Test", "email": "gati_shah@stokes.test", "gender": "male", "status": "active"}]');

            response.setStatus('OK');
            return response;

      
        
    }
    return null;
   
    } 
}