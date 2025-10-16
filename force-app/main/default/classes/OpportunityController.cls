public class OpportunityController {
    
    Public static void updateProfile(List<Id> oppIds){
        
        for(id oppId :oppIds){
            
            // Get Opportunit records
           Opportunity opp = [SELECT Id, Amount, Profile__c FROM Opportunity WHERE Id =: oppId];
            if(opp.Amount<10000){
                opp.Profile__c='Low';
            }else if(opp.Amount>50000){
                opp.Profile__c='High';
                
            }else{
                opp.Profile__c='Medium';
            }
            
            update opp;
            
        }
        
        
    }

}