trigger AccountTriggers on Account (before insert, after insert) {
    // Scenario 1:While user creating an account while user provides a Billing address 
    //scenario 2:While user creating an account ,if annual revenue is less than 1000, throw an error. 
    //Scenario 3: When user created an Account, write a logic to create contact with same name and associate account and contact   
    
    

    if (Trigger.isBefore && Trigger.isInsert ) {
        
        for (Account accRec:trigger.new){
            
            //Scenario 2
            if(accRec.AnnualRevenue< 1000){
                accRec.addError('Annual Revenue can not be less than 1000');
            }
            
            //scenario:1
            
            if(accRec.ShippingCity==null){
                accRec.ShippingCity=accRec.BillingCity;   
            }
             if(accRec.ShippingCountry==null){
                accRec.ShippingCountry=accRec.BillingCountry;   
            }
            
             if(accRec.ShippingState==null){
                accRec.ShippingState=accRec.BillingState;   
            }
            
             if(accRec.ShippingStreet==null){
                accRec.ShippingStreet=accRec.BillingStreet;   
            }
            
             if(accRec.ShippingPostalCode==null){
                accRec.ShippingPostalCode=accRec.BillingPostalCode;   

            }
            
        }
        
        
    }
    
    // Scenario 3:
    
    if (trigger.isAfter && trigger.isInsert){
        List<contact> conListToInsert =new List<contact>();
        for(Account accRec:trigger.new){
            contact con =new contact();
            con.LastName=accRec.Name;
            con.AccountId =accRec.Id;
            con.Credits_Completed__c = 0; // it's a required custom field on contact ✅ Default or placeholder value
            conListToInsert.add(con);
            
        }
        if(!conListToInsert.isEmpty()){
            INSERT conListToInsert;
            
        }
    }
    

}