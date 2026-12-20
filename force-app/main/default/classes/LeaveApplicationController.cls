public with sharing class LeaveApplicationController {
    @AuraEnabled(cacheable=true)
    public static List<Leave_Application__c> getLeaveApplications() {
        List<Leave_Application__History> historyRecords = [
            SELECT ParentId, NewValue
            FROM Leave_Application__History
            WHERE Field = 'Status__c'
              AND CreatedDate = TODAY
            ORDER BY CreatedDate DESC
        ];

        List<Id> recordIds = new List<Id>();
        for (Leave_Application__History hist : historyRecords) {
            if (hist.NewValue == 'Complete') {
                recordIds.add(hist.ParentId);
                break; // Since you want the latest only
            }
        }

        if (recordIds.isEmpty()) {
            return new List<Leave_Application__c>();
        }

        return [
            SELECT Id, Name, Employee_Full_Name__c, Leave_Type__c, Days__c, Status__c,
                   From_Date__c, To_Date__c, Reason__c, LastModifiedDate
            FROM Leave_Application__c
            WHERE Id IN :recordIds
        ];
    }
}