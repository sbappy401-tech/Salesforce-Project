import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LeaveApplicationLwcForm extends LightningElement {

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
            // If valid, submit the form
            this.template.querySelector('lightning-record-edit-form').submit(fields);
        }
    }

    handleSuccess(event) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Leave Application Created Successfully!',
                variant: 'success'
            })
        );
    }
}