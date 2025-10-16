public with sharing class CTLocationTracingController {

  public static List<Location__c> getrecentStatusChanges(){
    return [SELECT Id, Name, Address__c, Pincode__c, Red_Score__c, Status_Update_Date__c, Status__c FROM Location__c ORDER BY  Status_Update_Date__c DESC NULLS LAST LIMIT 100];
  }

  public static List<Location__c> searchLocation(string searchTerm){
    searchTerm = searchTerm + '%';
    return [SELECT Id, Name, Address__c, Pincode__c, Red_Score__c, Status_Update_Date__c, Status__c FROM Location__c 
                WHERE Name like: searchTerm
                OR Pincode__c like : searchTerm
                OR Address__c like :searchTerm
                
                ORDER BY Status_Update_Date__c DESC NULLS LAST];
  }
// serach location by Id
// return location__c
  public static Location__c getLocationById(string locationID){
     List<Location__c> locations = [SELECT Id, Name, Address__c, Pincode__c, Red_Score__c, Status_Update_Date__c, Status__c FROM Location__c
       WHERE Id=:locationID];

       if(locations!=null && locations.size()>0){
        return locations[0];

       }
       return null;

  }
    
    
  
}