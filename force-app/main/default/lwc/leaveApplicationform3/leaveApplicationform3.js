import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LeaveApplicationLwcForm extends LightningElement {
    @track leaveDays = 0;
    fromDate;
    toDate;

    handleDateChange(event) {
        const fieldType = event.target.dataset.field;
        const value = event.target.value;

        if (fieldType === 'from') {
            this.fromDate = value;
        } else if (fieldType === 'to') {
            this.toDate = value;
        }

        this.calculateLeaveDays();
        this.validateDates();  // run validation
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

    validateDates() {
        const toField = this.template.querySelector('[data-field="to"]');
        if (this.fromDate && this.toDate) {
            const start = new Date(this.fromDate);
            const end = new Date(this.toDate);

            if (end < start) {
                toField.setCustomValidity('To Date cannot be earlier than From Date.');
            } else {
                toField.setCustomValidity('');
            }
        } else {
            toField.setCustomValidity('');
        }
        toField.reportValidity();
    }

    handleSubmit(event) {
        event.preventDefault();
        const fields = event.detail.fields;

        // assign manual date values to LDS fields
        fields.From_Date__c = this.fromDate;
        fields.To_Date__c = this.toDate;

        const fromDate = new Date(this.fromDate);
        const toDate = new Date(this.toDate);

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