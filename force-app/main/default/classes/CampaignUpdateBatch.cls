public with sharing class CampaignUpdateBatch implements Database.Batchable<SObject>, Database.Stateful {

    private Integer numberOfExpiredCampaigns = 0;
    private Integer failedUpdates = 0;
    private List<String> errorMessages = new List<String>();

    // START method - define the scope of records to process
    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([
            SELECT Id, Name, StartDate, EndDate, Remaining_Donation_Amount__c, Status
            FROM Campaign
            WHERE EndDate < TODAY
              AND Remaining_Donation_Amount__c > 0
              AND (Status = NULL OR Status != 'Expired')
        ]);
    }

    // EXECUTE method - perform the logic for each batch of records
    public void execute(Database.BatchableContext bc, List<Campaign> scope) {
        if (scope.isEmpty()) return;

        for (Campaign eachCampaign : scope) {
            eachCampaign.Status = 'Expired';
        }

        Database.SaveResult[] results = Database.update(scope, false);

        for (Integer i = 0; i < results.size(); i++) {
            if (results[i].isSuccess()) {
                numberOfExpiredCampaigns++;
            } else {
                failedUpdates++;
                for (Database.Error err : results[i].getErrors()) {
                    errorMessages.add('Campaign ' + scope[i].Name + ': ' + err.getMessage());
                }
            }
        }
    }

    // FINISH method - post-processing or summary logging
    public void finish(Database.BatchableContext bc) {
        String summary = '✅ Campaign Expiration Batch Completed' +
                         '\n------------------------------------' +
                         '\nDate/Time: ' + Datetime.now().format() +
                         '\nTotal Campaigns Marked as Expired: ' + numberOfExpiredCampaigns +
                         '\nFailed Updates: ' + failedUpdates;

        if (!errorMessages.isEmpty()) {
            summary += '\n\nErrors:\n- ' + String.join(errorMessages, '\n- ');
        }

        System.debug(summary);

        // Send email summary to System Administrators
        List<String> adminEmails = new List<String>();
        for (User u : [
            SELECT Email FROM User
            WHERE IsActive = true AND Profile.Name LIKE 'System Administrator%'
        ]) {
            if (u.Email != null) adminEmails.add(u.Email);
        }

        if (adminEmails.isEmpty()) adminEmails.add(UserInfo.getUserEmail());

        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(adminEmails);
        mail.setSubject('Campaign Update Batch Summary');
        mail.setPlainTextBody(summary);
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
    }
}
