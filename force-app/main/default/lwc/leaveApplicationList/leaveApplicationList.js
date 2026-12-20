import { LightningElement, wire } from 'lwc';
import getLeaveApplications from '@salesforce/apex/LeaveApplicationController.getLeaveApplications';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LeaveApplicationList extends LightningElement {
    columns = [
        { label: 'Leave SC No', fieldName: 'Name' },
        { label: 'Employee Full Name', fieldName: 'Employee_Full_Name__c' },
        { label: 'Leave Type', fieldName: 'Leave_Type__c' },
        { label: 'Days', fieldName: 'Days__c', type: 'number' },
        { label: 'Status', fieldName: 'Status__c' },
        { label: 'Start Date', fieldName: 'From_Date__c', type: 'date' },
        { label: 'End Date', fieldName: 'To_Date__c', type: 'date' },
        { label: 'Reason', fieldName: 'Reason__c' }
    ];

    leaveApplications = [];
    error;

    @wire(getLeaveApplications)
    wiredLeaveApplications({ error, data }) {
        if (data) {
            this.leaveApplications = data;
        } else if (error) {
            this.error = error;
            this.leaveApplications = [];
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error loading record',
                    message: error.body.message,
                    variant: 'error'
                })
            );
        }
    }
}