import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LeaveApplicationLwcForm extends LightningElement {
    @track leaveDays = 0;
    fromDate;
    toDate;

    handleDateChange(event) {
        const fieldName = event.target.fieldName;
        const value = event.target.value;

        if (fieldName === 'From_Date__c') {
            this.fromDate = value;
        } else if (fieldName === 'To_Date__c') {
            this.toDate = value;
        }

        this.calculateLeaveDays();
    }

    calculateLeaveDays() {
        if (this.fromDate && this.toDate) {
            const start = new Date(this.fromDate);
            const end = new Date(this.toDate);

            if (end >= start) {
                const diffTime = end.getTime() - start.getTime();
                this.leaveDays = Math.floor(diffTime / (1000 * 3600 * 24)) + 1; 
            } else {
                this.leaveDays = 0;
            }
        } else {
            this.leaveDays = 0;
        }
    }

    handleSubmit(event) {
        event.preventDefault(); // Stop default submission
        const fields = event.detail.fields;

        const fromDate = new Date(fields.From_Date__c);
        const toDate = new Date(fields.To_Date__c);

        if (toDate < fromDate) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Validation Error',
                    message: 'To Date cannot be earlier than From Date.',
                    variant: 'error'
                })
            );
        } else {
            this.template.querySelector('lightning-record-edit-form').submit(fields);
        }
    }

    handleSuccess() {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Leave Application Created Successfully!',
                variant: 'success'
            })
        );
        this.leaveDays = 0; // reset after submission
    }
}