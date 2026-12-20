public with sharing class TrainingScheduleController {
 
    public static Training__c getTrainingDetail(Id trainingDetailId) {
        return [
            SELECT Id,
                   Employee__c,
                   Training_Name__c,
                   Start_Date__c,
                   End_Date__c,
                   Assessment_Status__c,
                   Skills__c
            FROM Training__c
            WHERE Id = :trainingDetailId
            LIMIT 1
        ];
    }
}