@IsTest
private class CampaignUpdateBatchTest {

    // Helper: build a Campaign quickly.
    // Remaining_Donation_Amount__c is a formula driven by Target_Donation_Amount__c and Achieved_Donation_Amount__c.
    // Control its value by setting Target and Achieved:
    // - Remaining > 0: Target > Achieved
    // - Remaining = 0: Target == Achieved
    private static Campaign mkCamp(String name, Integer endOffsetDays, Decimal target, Decimal achieved, String status) {
        Campaign c = new Campaign();
        c.Name  = name;
        c.StartDate = Date.today().addDays(-30);
        c.EndDate   = Date.today().addDays(endOffsetDays);
        c.Status    = status; // e.g., 'Planned' or 'Expired'
        c.Target_Donation_Amount__c = target;
        c.Achieved_Donation_Amount__c = achieved;
        return c;
    }

    @IsTest
    static void test_Batch_DirectExecution() {
        // Arrange: 4 campaigns covering all branches
        // Configure data so the Remaining formula behaves as needed:
        // c1: Past EndDate, Remaining > 0 => Eligible to expire
        Campaign c1 = mkCamp('PastDate_Remaining_Positive',  -1, 100, 0, 'Planned'); // Target 100 - Achieved 0 = 100 (>0)
        // c2: Past EndDate, Remaining = 0 => Not eligible
        Campaign c2 = mkCamp('PastDate_Remaining_Zero',      -1, 100, 100, 'Planned'); // 0
        // c3: Future EndDate, Remaining > 0 => Not eligible due to date
        Campaign c3 = mkCamp('FutureDate_Remaining_Positive',  5, 100, 0, 'Planned'); // >0 but future date
        // c4: Past EndDate, Already Expired => Should remain expired
        Campaign c4 = mkCamp('PastDate_AlreadyExpired',      -2, 100, 0, 'Expired');

        insert new List<Campaign>{ c1, c2, c3, c4 };

        Test.startTest();
        Database.executeBatch(new CampaignUpdateBatch(), 200);
        Test.stopTest();

        // Reload and assert
        Map<Id, Campaign> after =
            new Map<Id, Campaign>([
                SELECT Id, Status
                FROM Campaign
                WHERE Id IN :new Set<Id>{ c1.Id, c2.Id, c3.Id, c4.Id }
            ]);

        System.assertEquals('Expired', after.get(c1.Id).Status,
            'c1 (yesterday, remaining > 0) must be expired.');
        System.assertNotEquals('Expired', after.get(c2.Id).Status,
            'c2 (remaining = 0) must NOT be expired.');
        System.assertNotEquals('Expired', after.get(c3.Id).Status,
            'c3 (future EndDate) must NOT be expired.');
        System.assertEquals('Expired', after.get(c4.Id).Status,
            'c4 was already expired and should remain so.');
    }

    @IsTest
    static void test_Scheduler_RunsBatch() {
        // Arrange: one campaign that should expire
        // Past EndDate and Remaining > 0 (Target > Achieved)
        Campaign cx = mkCamp('Sched_PastDate_Remaining_Positive', -1, 50, 10, 'Planned');
        insert cx;

        Test.startTest();
        // Schedule to run once during Test.stopTest()
        String cron = '0 0 1 * * ?';
        System.schedule('UT_CampaignUpdateBatch_1AM', cron, new CampaignUpdateScheduler());
        Test.stopTest();

        Campaign refreshed = [SELECT Status FROM Campaign WHERE Id = :cx.Id];
        System.assertEquals('Expired', refreshed.Status,
            'Scheduled job should mark eligible campaign as Expired.');
    }
}
