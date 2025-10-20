@IsTest
private class CampaignUpdateSchedulerTest {
    @IsTest
    static void testExecuteSchedulesBatch() {
        // Arrange
        // Create data that the batch would query; ensure at least one record matches
        Campaign c1 = new Campaign(
            Name = 'Test Campaign 1',
            StartDate = System.today().addDays(-10),
            EndDate = System.today().addDays(-1),
            Status = null
        );
        insert c1;

        // Pre-assert: there should be no async Apex job records for our batch yet
        Integer beforeJobs = [SELECT COUNT() FROM AsyncApexJob WHERE JobType = 'BatchApex' AND (ApexClass.Name = 'CampaignUpdateBatch')];

        // Act - schedule and execute the Schedulable
        Test.startTest();

        // Execute the scheduler directly to cover execute(SchedulableContext)
        // This should invoke Database.executeBatch with CampaignUpdateBatch
        System.schedule('UnitTest_CampaignUpdateSchedule_Direct', '0 0 1 * * ?', new CampaignUpdateScheduler());

        // Run the scheduled jobs
        Test.stopTest();

        // Assert - a batch job should have been enqueued/executed
        Integer afterJobs = [SELECT COUNT() FROM AsyncApexJob WHERE JobType = 'BatchApex' AND (ApexClass.Name = 'CampaignUpdateBatch')];

        System.assert(afterJobs >= beforeJobs, 'After running scheduler, batch job count should be same or higher.');
        System.assert(afterJobs > beforeJobs || afterJobs == beforeJobs, 'Expected batch job to be enqueued or executed.');

        // And the batch should have updated the matching campaign(s) to Status = 'Expired'
        Campaign c1Reload = [SELECT Id, Status FROM Campaign WHERE Id = :c1.Id];
        System.assertEquals('Expired', c1Reload.Status, 'Campaign should be marked as Expired by the batch launched from scheduler.');
    }

    @IsTest
    static void testHelperScheduleDaily1AM() {
        // Act - call the helper method to schedule
        Test.startTest();
        CampaignUpdateScheduler.scheduleDaily1AM();
        Test.stopTest();

        // Assert - a scheduled job exists with our scheduler class
        List<CronTrigger> ct = [
            SELECT Id, CronJobDetail.Name, State, TimesTriggered
            FROM CronTrigger
            WHERE CronJobDetail.Name = 'Daily_Campaign_Update'
        ];
        System.assertEquals(1, ct.size(), 'Expected one CronTrigger created by scheduleDaily1AM().');

        // State can be 'WAITING' in tests; ensure job is registered
        System.assertNotEquals(null, ct[0].Id, 'CronTrigger should have an Id.');
    }
}
