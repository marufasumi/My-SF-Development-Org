public class LeadTriggerHandler {

    public static void updateClosedLostDateField(List<Lead>leadTriggerNew,List<Lead>leadTriggerOld,Map<Id,Lead>leadTriggerOldMap, Map<Id,Lead>leadTriggerNewMap){
// for new record
        if (leadTriggerOld==null) { // this is for new trigger.new/insert
            for (Lead eachLead : leadTriggerNew) {
                // if status =contacted, contacted Date =now
                // if status is open or null or lead is just created , created Date =now
                //if status =closed won, closed won date =now

                /*if (eachLead.Status=='Closed - Not Converted') {
                    eachLead.Closed_Lost_Date__c =Datetime.now();*/

                    switch on eachLead.Status{
                        when null{
                            eachLead.Created_Date__c=Datetime.now();
                        }

                        when ''{
                            eachLead.Created_Date__c=Datetime.now();

                        }
                        when 'Open - Not Contacted' {
                            eachLead.Created_Date__c=Datetime.now();
                            
                        }
                        when 'Working - Contacted'{
                            eachLead.Contacted_Date__c=Datetime.now();
                            
                        }
                        when 'Closed - Converted'{
                            eachLead.Closed_Won_Date__c=Datetime.now();

                        }
                        when '	Closed - Not Converted'{
                            eachLead.Closed_Lost_Date__c=Datetime.now();

                        }
                    }


            }
               
// for update
        if (leadTriggerOld != null) {
            for (Lead eachLead : leadTriggerNew) {
                if (leadTriggerOldMap.get(eachLead.id).Status !=eachLead.Status// old !=new
                && eachLead.Status=='Closed - Not Converted')  {

                eachLead.Closed_Lost_Date__c =Datetime.now();



                    
                }

                
            }
           

            
        }

    }

    
}
}