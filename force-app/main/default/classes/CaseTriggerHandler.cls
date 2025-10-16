public class CaseTriggerHandler {
    public static void printStatusdetails(List<Case> caseTriggerNew, List<Case>caseTriggerOld,Map<Id,Case>caseTriggerNewMap,Map<Id,Case>CaseTriggerOldMap){

       
            if (caseTriggerOld==null) {  //trigger.isInsert ==caseTriggerOld==null

              //list<case> caseTriggerNew =trigger.new;
              for (case eachCase : caseTriggerNew) { //trigger.new == caseTriggerNew
                system.debug('Stage name set to '+ eachCase.Status);
                
              }
              
            }
            if (caseTriggerOld != null) {//trigger.isUpdate =caseTriggeold!=null
             
    
              for (case eachCase : caseTriggerNew) {
               
                case oldCase = caseTriggerOldMap.get(eachCase.Id); //trigger.oldMap
              
        
              if (oldCase.Status != eachCase.Status) {
             
                system.debug('Status updated to '+eachCase.Status);
                
              }
            
        
                
              }
        
            
        
              
            }
        
          

    }
}