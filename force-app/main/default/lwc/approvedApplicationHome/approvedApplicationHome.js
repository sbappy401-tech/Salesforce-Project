import { LightningElement, wire } from 'lwc';
import getCompletedLeaveApplications from '@salesforce/apex/LeaveApplicationController.getCompletedLeaveApplications';

export default class CompletedLeaveApplications extends LightningElement {
    leaveApplications;
    error;

    columns = [
    { label: 'Leave SC No', fieldName: 'Name' },
    { label: 'Employee Name', fieldName: 'Employee_Full_Name__c' },
    { label: 'Current Project', fieldName: 'Current_Project__c' },
    { label: 'Days', fieldName: 'Days__c', type: 'number' },
    { label: 'Status', fieldName: 'Status__c' },
    { 
        label: 'Approver', 
        fieldName: 'ApproverName', // 👈 Custom field mapping
        type: 'text' 
    }
];

    @wire(getCompletedLeaveApplications)
    wiredLeaveApplications({ error, data }) {
        if (data) {
            this.leaveApplications = data;
            this.error = undefined;
        } else if (error) {
            this.error = error.body.message;
            this.leaveApplications = undefined;
        }
    }
}