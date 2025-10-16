public with sharing class CTPersonController {
    public static string getToken(string mobileNo){
      Blob value =Blob.valueOf(mobileNo);
      Blob hash = Crypto.generateDigest('MD5', value);
      //get the string value of hash blob
      return EncodingUtil.base64Encode(hash);

    }
    //get 100 contact with recent health status changes
    public static List<Person__c> getRecentHealthChanges(){
      List <Person__c> people =[SELECT Id, Token__c, Health_Status__c, Name, Mobile__c, Status_Update_Date__c FROM Person__c ORDER BY  Status_Update_Date__c DESC NULLS LAST LIMIT 100];
      return people;
    }

    public static List <Person__c> searchPeople(string searchTerm){
      searchTerm =searchTerm +'%';


      return [SELECT Id, Name, Health_Status__c, Mobile__c, Status_Update_Date__c, Token__c FROM Person__c WHERE Name Like :searchTerm  OR mobile__c Like :searchTerm OR token__c Like :searchTerm ORDER BY  Status_Update_Date__c DESC ];


    }
 Public static Person__c getPersonById(String personId){
  List<Person__c> people = [SELECT Id, Token__c, Health_Status__c, Name, Mobile__c, Status_Update_Date__c FROM Person__c WHERE id =: personId];
  if (people!=null && people.size()>0) {
    return people[0];
    
  }
  return null;

 }


  }