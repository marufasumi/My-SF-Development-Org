trigger TourGuideTrigger on Tour_Guide__c (before insert, before update) {

    // Collect all Guide IDs from new records
    Set<Id> guideIds = new Set<Id>();
    for (Tour_Guide__c tg : Trigger.new) {
        if (tg.Guide__c != null) {
            guideIds.add(tg.Guide__c);
        }
    }

    // Map to hold existing tour guide records by guide
    Map<Id, List<Tour_Guide__c>> existingGuideTours = new Map<Id, List<Tour_Guide__c>>();

    if (!guideIds.isEmpty()) {
        existingGuideTours = new Map<Id, List<Tour_Guide__c>>();
        for (Tour_Guide__c tg : [
            SELECT Id, Guide__c, Tour__c
            FROM Tour_Guide__c
            WHERE Guide__c IN :guideIds
        ]) {
            if (!existingGuideTours.containsKey(tg.Guide__c)) {
                existingGuideTours.put(tg.Guide__c, new List<Tour_Guide__c>());
            }
            existingGuideTours.get(tg.Guide__c).add(tg);
        }
    }

    // Validation
    for (Tour_Guide__c tg : Trigger.new) {
        if (tg.Guide__c == null) continue;

        // Skip existing record itself when updating
        List<Tour_Guide__c> existingList = existingGuideTours.get(tg.Guide__c);
        if (existingList != null) {

            for (Tour_Guide__c existing : existingList) {
                if (Trigger.isUpdate && existing.Id == tg.Id) continue;

                // Rule 1: Guide already has another tour
                if (existing.Tour__c != tg.Tour__c) {
                    tg.addError('This Guide is already assigned to another Tour.');
                    break;
                }

                // Rule 2: Same Tour twice
                if (existing.Tour__c == tg.Tour__c) {
                    tg.addError('This Guide is already registered for this Tour.');
                    break;
                }
            }
        }
    }
}