public with sharing class TrainingFormapex {
    
    public static void TrainingFormapexmethod(Id trainingId) {
        try {
            Training__c training = [
                SELECT Id, Name, Training_Name__c, Start_Date__c, End_Date__c,
                       Employee__r.Email_Address__c, Employee__r.Full_Name__c
                FROM Training__c
                WHERE Id = :trainingId
                LIMIT 1
            ];

            if (training == null || training.Employee__r.Email_Address__c == null) {
                throw new AuraHandledException('Employee email is missing.');
            }

            // Collect attached docs
            List<ContentDocumentLink> docLinks = [
                SELECT ContentDocumentId
                FROM ContentDocumentLink
                WHERE LinkedEntityId = :trainingId
            ];
            Set<Id> docIds = new Set<Id>();
            for (ContentDocumentLink link : docLinks) {
                docIds.add(link.ContentDocumentId);
            }

            List<Messaging.EmailFileAttachment> attachments = new List<Messaging.EmailFileAttachment>();
            if (!docIds.isEmpty()) {
                List<ContentVersion> versions = [
                    SELECT Title, VersionData, FileExtension
                    FROM ContentVersion
                    WHERE ContentDocumentId IN :docIds
                    AND IsLatest = TRUE
                ];
                for (ContentVersion version : versions) {
                    if (version.VersionData != null) {
                        Messaging.EmailFileAttachment att = new Messaging.EmailFileAttachment();
                        att.setFileName(version.Title + '.' + version.FileExtension);
                        att.setBody(version.VersionData);
                        attachments.add(att);
                    }
                }
            }

            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new List<String>{ training.Employee__r.Email_Address__c });
            mail.setSubject(
                'Training Assignment: ' + training.Training_Name__c +
                ' | Employee: ' + training.Employee__r.Full_Name__c
            );

            // Nicely formatted dates
            String startDateStr = (training.Start_Date__c != null) ? training.Start_Date__c.format() : '';
            String endDateStr   = (training.End_Date__c   != null) ? training.End_Date__c.format()   : '';

            // Safe record URL (no deprecated getSalesforceBaseUrl)
            String baseUrl = System.Url.getOrgDomainUrl().toExternalForm();
            String recordUrl = baseUrl + '/lightning/r/Training__c/' + training.Id + '/view';

            String body =
                'Hello ' + training.Employee__r.Full_Name__c + ',\n\n' +
                'You have been assigned to training: ' + training.Training_Name__c + '\n' +
                'Start Date: ' + startDateStr + '\n' +
                'End Date: ' + endDateStr + '\n\n' +
                'View your training details here:\n' + recordUrl + '\n\n' +
                (attachments.isEmpty() ? 'No training documents were attached.\n\n' :
                                         'Please find the attached training documents.\n\n') +
                'If you need to request an extension, please reply to your HR representative.\n\n' +
                'Thank you.';

            mail.setPlainTextBody(body);
            if (!attachments.isEmpty()) {
                mail.setFileAttachments(attachments);
            }

            Messaging.sendEmail(new Messaging.SingleEmailMessage[]{ mail });
        } catch (Exception e) {
            throw new AuraHandledException('Failed to send email: ' + e.getMessage());
        }
    }
}