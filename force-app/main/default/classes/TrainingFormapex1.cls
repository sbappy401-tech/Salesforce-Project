public with sharing class TrainingFormapex1 {

 
    public static String getContentDocumentId(String contentVersionId) {
        ContentVersion cv = [
            SELECT ContentDocumentId
            FROM ContentVersion
            WHERE Id = :contentVersionId
            LIMIT 1
        ];
        return cv.ContentDocumentId;
    }

    @AuraEnabled
    public static void saveDescription(Id recordId, String description) {
        if (recordId == null) {
            throw new AuraHandledException('Record ID cannot be null.');
        }

        Training__c record = [
            SELECT Id, Description__c
            FROM Training__c
            WHERE Id = :recordId
            LIMIT 1
        ];

        if (record == null) {
            throw new AuraHandledException('Training record not found for the provided Id.');
        }

        record.Description__c = description;

        try {
            update record;
        } catch (DmlException e) {
            throw new AuraHandledException('Failed to update description: ' + e.getMessage());
        }
    }
}