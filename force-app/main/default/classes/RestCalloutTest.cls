@isTest
public with sharing class RestCalloutTest {
  @isTest
    private static void getUsersTest(){
        RestCalloutMock mock = new RestCalloutMock();
        Test.setMock(HttpCalloutMock.class, mock);
        HttpResponse response =RestCallout.getUsers();
        System.assertEquals(response.getStatus(),'OK');
        System.assertEquals(response.getStatusCode(), 200);


    }

    @isTest
    private static void postUsersTest(){
        RestCalloutMock mock = new RestCalloutMock();
        Test.setMock(HttpCalloutMock.class, mock);
        HttpResponse response =RestCallout.postUsers();
        System.assertEquals(response.getStatus(),'OK');
        System.assertEquals(response.getStatusCode(), 201);


    }
    
}