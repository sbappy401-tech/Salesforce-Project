public class LeaveApplicationTriggerHandler {
    
    public static void sendEmailToApprover(List<Leave_Application__c> leaves) {
        // Collect Approver IDs where status is Applied
        Set<Id> approverIds = new Set<Id>();
        for (Leave_Application__c leave : leaves) {
            if (leave.Approver__c != null && leave.Status__c == 'Applied') {
                approverIds.add(leave.Approver__c);
            }
        }
        
        if (approverIds.isEmpty()) {
            return; // No emails to send
        }
        
        // Query approver details
        Map<Id, User> approverMap = new Map<Id, User>(
            [SELECT Id, Email, Name FROM User WHERE Id IN :approverIds]
        );
        
        // Prepare email messages
        List<Messaging.SingleEmailMessage> emailMessages = new List<Messaging.SingleEmailMessage>();
        
        for (Leave_Application__c leave : leaves) {
            User approver = approverMap.get(leave.Approver__c);
            if (approver != null && leave.Status__c == 'Applied') {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                mail.setToAddresses(new String[] { approver.Email });
                mail.setSubject('Leave Application - Status Applied');
                
                String baseUrl  = URL.getOrgDomainUrl().toExternalForm();
                String recordUrl = baseUrl + '/lightning/r/Training_Detail__c/' + leave.Id + '/view';
                
                String body = 'Hello ' + approver.Name + ',\n\n' +
                              'A leave application has been set to "Applied" by ' + leave.Employee_Name__c + '.\n' +
                              'From Date: ' + leave.From_Date__c + '\n' +
                              'To Date: ' + leave.To_Date__c + '\n' +
                              'Reason: ' + leave.Reason__c + '\n\n' +
                              'view the Link'+recordUrl+'\n' +
                              'Please review it in Salesforce.';
                
                mail.setPlainTextBody(body);
                emailMessages.add(mail);
            }
        }
        
        // Send all emails at once
        if (!emailMessages.isEmpty()) {
            Messaging.sendEmail(emailMessages);
        }
    }

    
    public static void sendUpdateEmail(List<Leave_Application__c> newRecords, Map<Id, Leave_Application__c> oldMap) {
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for (Leave_Application__c leaveApp : newRecords) {
            Leave_Application__c oldLeaveApp = oldMap.get(leaveApp.Id);

            // Track changed fields
            List<String> changedFields = new List<String>();

            // Compare fields manually
            if (leaveApp.Employee_Name__c != oldLeaveApp.Employee_Name__c) {
                changedFields.add('Employee Name');
            }
            if (leaveApp.Current_Project__c != oldLeaveApp.Current_Project__c) {
                changedFields.add('Current Project');
            }
            if (leaveApp.Leave_Type__c != oldLeaveApp.Leave_Type__c) {
                changedFields.add('Leave Type');
            }
            if (leaveApp.From_Date__c != oldLeaveApp.From_Date__c) {
                changedFields.add('From Date');
            }
            if (leaveApp.To_Date__c != oldLeaveApp.To_Date__c) {
                changedFields.add('To Date');
            }
            if (leaveApp.Days__c != oldLeaveApp.Days__c) {
                changedFields.add('Days');
            }
            if (leaveApp.Reason__c != oldLeaveApp.Reason__c) {
                changedFields.add('Reason');
            }
            if (leaveApp.Status__c != oldLeaveApp.Status__c) {
                changedFields.add('Status');
            }
            if (leaveApp.Description__c != oldLeaveApp.Description__c) {
                changedFields.add('Description');
            }

            if (!changedFields.isEmpty()) {
                // Get record owner email
                User owner = [SELECT Email FROM User WHERE Id = :leaveApp.OwnerId LIMIT 1];

                // Build plain text message
                String body = 'The leave application record "' + leaveApp.Name + '" has been updated.\n\n'
                            + 'Updated Fields:\n';

                for (String f : changedFields) {
                    body += '- ' + f + '\n';
                }

                body += '\nOpen the record in Salesforce: ' 
                      + System.Url.getOrgDomainUrl().toExternalForm() + '/' + leaveApp.Id;

                // Prepare email
                Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                email.setToAddresses(new String[] { owner.Email });
                email.setSubject('Leave Application Updated: ' + leaveApp.Name);
                email.setPlainTextBody(body);  // Plain text email

                emails.add(email);
            }
        }

        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    }
}