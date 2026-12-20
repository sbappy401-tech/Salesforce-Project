import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import { getRecord } from 'lightning/uiRecordApi';


export default class LeaveApplicationLwcForm extends LightningElement {
    @track leaveDays = 0;
    fromDate;
    toDate;
    @track reason = '';
    @track description = '';
    @track fullName = '';

    todayDate = new Date().toISOString().split('T')[0];

    
    handleDateChange(event) {
        const fieldType = event.target.dataset.field;
        const value = event.target.value;

        if (fieldType === 'from') {
            this.fromDate = value;

            const fromInput = this.template.querySelector('[data-field="from"]');
            const selectedDate = new Date(this.fromDate);
            const today = new Date(this.todayDate);

            if (fromInput && typeof fromInput.setCustomValidity === 'function') {
                if (selectedDate < today) {
                    fromInput.setCustomValidity('From Date cannot be earlier than today.');
                } else {
                    fromInput.setCustomValidity('');
                }
                fromInput.reportValidity();
            }
        } else if (fieldType === 'to') {
            this.toDate = value;
        }

        this.calculateLeaveDays();
        this.validateDates();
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
        if (!toField) return; // avoid null reference errors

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

    if (!this.fromDate || !this.toDate) {
        this.dispatchEvent(new ShowToastEvent({
            title: 'Validation Error',
            message: 'From Date and To Date are required.',
            variant: 'error'
        }));
        return;
    }

    const start = new Date(this.fromDate);
    const end = new Date(this.toDate);

    if (end < start) {
        this.dispatchEvent(new ShowToastEvent({
            title: 'Validation Error',
            message: 'To Date cannot be earlier than From Date.',
            variant: 'error'
        }));
        return;
    }

    fields.From_Date__c = this.fromDate;
    fields.To_Date__c = this.toDate;

    const recordEditForm = this.template.querySelector('lightning-record-edit-form');
    if (recordEditForm) {
        recordEditForm.submit(fields);
    } else {
        this.dispatchEvent(new ShowToastEvent({
            title: 'Form Error',
            message: 'Form is not available.',
            variant: 'error'
        }));
    }
}
handleError(event) {
    this.dispatchEvent(new ShowToastEvent({
        title: 'Save Error',
        message: JSON.stringify(event.detail),
        variant: 'error'
    }));
}

handleSuccess(event) {
    this.dispatchEvent(new ShowToastEvent({
        title: 'Success',
        message: 'Leave application submitted successfully!',
        variant: 'success'
    }));
}
handleReasonChange(event) {
    const value = event.target.value;
    const wordCount = value.trim().split(/\s+/).length;

    const reasonInput = this.template.querySelector('[data-field="reason"]');
    if (reasonInput && typeof reasonInput.setCustomValidity === 'function') {
        if (wordCount > 255) {
            reasonInput.setCustomValidity('Reason cannot exceed 255 words.');
        } else {
            reasonInput.setCustomValidity('');
            this.reason = value;
        }
        reasonInput.reportValidity();
    }
}

handleDescriptionChange(event) {
    const value = event.target.value;
    const wordCount = value.trim().split(/\s+/).length;

    const descriptionInput = this.template.querySelector('[data-field="description"]');
    if (descriptionInput && typeof descriptionInput.setCustomValidity === 'function') {
        if (wordCount > 255) {
            descriptionInput.setCustomValidity('Description cannot exceed 255 words.');
        } else {
            descriptionInput.setCustomValidity('');
            this.description = value;
        }
        descriptionInput.reportValidity();
    }
}

}