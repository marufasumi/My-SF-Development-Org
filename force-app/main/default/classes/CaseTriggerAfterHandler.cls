public with sharing class CaseTriggerAfterHandler {
    public static void createDefaultTask(List<Case>caseTriggerNew){
        //create task list
        List<Task> createTask =new List<Task>();
        // for loop on case
        for (Case eachCase : caseTriggerNew) {
             //create a task
        Task t =new Task();
        //set fields
        t.Subject='Email';
        t.Priority='Normal';
        t.WhatId=eachCase.ContactId;
        t.WhoId =eachCase.Id;
        t.ActivityDate =Date.today();
        //add to task list
        createTask.add(t);
            
        }
       
        
        //insert task list

        if (!createTask.isEmpty()) {
            insert createTask;
            
        }


    


    }
   
}