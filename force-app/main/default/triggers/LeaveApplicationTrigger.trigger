trigger LeaveApplicationTrigger on Leave_Application__c (after insert, after update) {
    // Send email when Status is Applied
    if ((Trigger.isAfter && Trigger.isInsert) || (Trigger.isAfter && Trigger.isUpdate)) {
        LeaveApplicationTriggerHandler.sendEmailToApprover(Trigger.new);
    }
    if (Trigger.isAfter && Trigger.isUpdate) {
        LeaveApplicationTriggerHandler.sendUpdateEmail(Trigger.new, Trigger.oldMap);
    }
}