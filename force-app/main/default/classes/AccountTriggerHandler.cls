public class AccountTriggerHandler {
    public static void updateBillingAddress(List<Account>accountTriggerNew){
        // for each loop to fetch each new record

        if (accountTriggerNew!=null) {

            // scenario 2

            for (Account eachAccount :accountTriggerNew) {
                if (eachAccount.AnnualRevenue<1000) {
                    eachAccount.addError(' Annual revenue can not be les than 1000');

                    
                }
                // scenario 1
              
                    if (eachAccount.ShippingCity==null ) {
                        eachAccount.ShippingCity =eachAccount.BillingCity;
                      
                        
         
                    }
                    if (eachAccount.ShippingCountry==null) {
                        eachAccount.ShippingCountry=eachAccount.BillingCountry;
                        
                    }
    
                    if (eachAccount.ShippingState==null) {
                        eachAccount.ShippingState =eachAccount.BillingState;
                        
                    }
                   // eachAccount.ShippingAddress=eachAccount.BillingAddress;
                    
                    
                
                
            }
            

            
        } 
       


      

    }

     // Scenario 3
     //When user created an account , write a logic to create contact with same name 
     //and associate account and contact.
            // after insert logic to create new contact when account is created
            //add the new reord in a list
            //insert that list


    public static void createContact(List<Account>accountTriggerNew){
        if (accountTriggerNew!=null) {

            List<Contact> conListToInsert = new List<contact>();
                
          
            for (Account eachAccount : accountTriggerNew) {
                Contact con = new Contact();
                con.LastName =eachAccount.Name;
                con.AccountId=eachAccount.Id;
                conListToInsert.add(con);
                
            }
    
            if (conListToInsert.size()>0) {
                INSERT conListToInsert;
                
            }
        }
            
        }

        //Scenario 4:When user updates account record, if user changes account name, 
        //through an error “Account name once created can not be modified” 


        public static void nameUpdateError(List<Account>accountTriggerNew,List<Account> accountTriggerOld, Map<Id,Account>accountTriggerOldMap, Map<Id,Account>accountNewMap){

             // get all the old record Id by using old map
             // fetch all new record trigger.new
             //compare new record name to old record name 
            // if not same throuh an error


             if (accountTriggerOld!=null) {   //accountTriggerOld!=null == update

                for (Account eachAcc : accountTriggerNew) {
                    Account oldAcc = accountTriggerOldMap.get(eachAcc.id);

                    if (oldAcc.Name!=eachAcc.Name) {
                        eachAcc.addError('Account Name can not be modified');
                        
                    }

                
                }
                
             }

        }

         

    //On user updating account record, if billing address is changed , 
    //update all it’s child contacts mail address field same as account billing address

    // Fetch all new record
    // create new contact 
    // add them in a list and insert
    // fetch all old record id
    // compare all new record field to old record field
    // if not same perform update operation

    public static void updateContactMailingAddress(List<Account>accountTriggerOld,List<Account>accountTriggerNew,Map<Id,Account>accountTriggerNewMap,Map<Id,Account>accountTriggerOldMap ){

        if (accountTriggerOld!=null) {

             Set<Id> accIdWhichGotBillingAddressChanged =new Set<Id>();

            for (Account eachAcc : accountTriggerNew) {

                // fetch the old record first
              
                Account oldAcc = accountTriggerOldMap.get(eachAcc.id);

                // compare the old record with new record
                if (oldAcc.BillingStreet!=eachAcc.BillingStreet) {

                    accIdWhichGotBillingAddressChanged.add(eachAcc.Id); 

             //accIdWhichGotBillingAddressChanged  will have account ID which got billing address changed
                    
                }      
                
            }

            ////query the contact

        // this query will have all the account for which billing address has been changed
            List<Account> accWithContact = [SELECT id, name,billingstreet,billingstate,billingcountry,billingcity,(select id, name from contacts) from Account where Id in :accIdWhichGotBillingAddressChanged];

          // now run for loop for this account list and set the address for contact
            List<Contact> contListToUpdate = new List<Contact>();// will put all those contact to this list
            for (Account acc : accWithContact) {
  
              List<Contact> conOfLoopedAccount = acc.Contacts;//grab all the contact for accWithConatct list
   // run loop on this contact list and upadate the address
              for (Contact con :conOfLoopedAccount) {
                  con.MailingCity =acc.BillingCity;
                  con.MailingStreet =acc.BillingStreet;
                  con.MailingState=acc.BillingState;
                  con.MailingCountry=acc.BillingCountry;
  
                  contListToUpdate.add(con);
                  
              }
              
            }
  
            if (contListToUpdate.size()>0) {
              update contListToUpdate;
              
            }

          
                
            }
            
        }


        public static void notDeleteActiveAccount(List<Account>accountTriggerOld,
        Map<Id,Account>accountTriggerOldMap){

            // trigger.new is not available in delete operation

            if (accountTriggerOld!=null) {
                for (Account eachAcc : accountTriggerOld) {

                    if (eachAcc.Active__c=='Yes') {
                        eachAcc.addError('An active account can not be deleted');
                        
                    }
                    
                }
                
            }


        }

        public static void sentAccDelConfirmationEmail(List<Account>accountTriggerOld,
        Map<Id,Account>accountTriggerOldMap){

            if (accountTriggerOld!=null) {
                // sending email to the user who deletes the record
                //trigger.new /trigger.newmap is not available in delete operation

                List<Messaging.SingleEmailMessage> mymails = new List<Messaging.SingleEmailMessage>();
                for (Account eachOldAcc : accountTriggerOld) {
                    // get the messaging code from google
                    Messaging.SingleEmailMessage mymail = new Messaging.SingleEmailMessage();
                    List<String> emailAddress = new List<String>();
                    emailAddress.add(UserInfo.getUserEmail()); 
                    // userInfo is a standard class and getUserEmail is a method of this class

                    mymail.setToAddresses(emailAddress); 
                    // to address is the address of person to whom we need to send an email
                    mymail.setSubject('Account has been successfully deleted'+ eachOldAcc.Name);// email subject

                    // email body

                    mymail.setPlainTextBody('Hello! No body written here.Please refer to the subject');

                    mymails.add(mymail);
   
                }
                // to send messages
                Messaging.sendEmail(mymails);
                
            }


        }

        public static void sendEmailAfterAccRestored(
        Map<Id,Account>accountTriggerNewMap,List<Account>accountTriggerNew){

            if (accountTriggerNew!=null) {
                // sending email to the user who restore the records
                // we are getting the record as a triggr.new /insert operation but id would be same as previous id
                //trigger.old/trigger.old map is not available in undelete


                List<Messaging.SingleEmailMessage> mymails = new List<Messaging.SingleEmailMessage>();
                for (Account eachAcc : accountTriggerNew) {
                    // get the messaging code from google
                    Messaging.SingleEmailMessage mymail = new Messaging.SingleEmailMessage();
                    List<String> emailAddress = new List<String>();
                    emailAddress.add(UserInfo.getUserEmail()); 
                    // userInfo is a standard class and getUserEmail is a method of this class

                    mymail.setToAddresses(emailAddress); 
                    // to address is the address of person to whom we need to send an email
                    mymail.setSubject('Account has been successfully restored'+ eachAcc.Name);// email subject

                    // email body

                    mymail.setPlainTextBody('Hello! No body written here.Please refer to the subject');

                    mymails.add(mymail);
   
                }
                // to send messages
                Messaging.sendEmail(mymails);


            }

        }


    }