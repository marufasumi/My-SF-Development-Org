global with sharing class CampaignUpdateScheduler implements Schedulable {
    global void execute(SchedulableContext sc) {
        Database.executeBatch(new CampaignUpdateBatch(), 200);
    }

    // Helper method to schedule automatically
    public static void scheduleDaily1AM() {
        String cron = '0 0 1 * * ?'; // runs at 1:00 AM daily
        System.schedule('Daily_Campaign_Update', cron, new CampaignUpdateScheduler());
    }
}
