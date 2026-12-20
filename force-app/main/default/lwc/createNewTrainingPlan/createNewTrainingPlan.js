import { LightningElement,track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation'; // :white_tick: Import Navigation
import saveDescription from '@salesforce/apex/TrainingFormapex1.saveDescription';
import getContentDocumentId from '@salesforce/apex/TrainingFormapex1.getContentDocumentId';
import sendEmail  from '@salesforce/apex/TrainingFormapex.TrainingFormapexmethod';
export default class createNewTrainingPlan extends NavigationMixin(LightningElement) {
    @track createdRecordId;
    @track status;
    @track description = '';
    @track trainingName = '';
    @track startDate = '';
    @track endDate = '';
    @track assessmentDate = '';
    @track remarks = '';
    @track trainingNameError = '';
    @track startDateError = '';
    @track endDateError = '';
    @track assessmentDateError = '';
    @track trainingNameClass = '';
    @track startDateClass = '';
    @track endDateClass = '';
    @track assessmentDateClass = '';
    today = new Date().toISOString().split('T')[0];
    isSubmitting = false;
    handleTrainingNameChange(event) {
        this.trainingName = event.target.value;
        const regex = /^[a-zA-Z0-9 ]*$/;
        if (!this.trainingName) {
            this.trainingNameError = 'Training Name is required';
            this.trainingNameClass = 'slds-has-error';
        } else if (!regex.test(this.trainingName)) {
            this.trainingNameError = 'Only letters and numbers allowed';
            this.trainingNameClass = 'slds-has-error';
        } else if (this.trainingName.startsWith(' ')) {
            this.trainingNameError = 'Cannot start with space';
            this.trainingNameClass = 'slds-has-error';
        } else if (/\s{2,}/.test(this.trainingName)) {
        this.trainingNameError = 'Only single spaces allowed between words';
        this.trainingNameClass = 'slds-has-error';
        } else {
            this.trainingNameError = '';
            this.trainingNameClass = '';
        }
    }
    handleTrainingNameBlur(event) {
        this.handleTrainingNameChange(event);
        if (this.trainingNameError) event.target.focus();
    }
    handleStartDateChange(event) {
        this.startDate = event.target.value;
        this.calculateStatus();
        if (!this.startDate) {
            this.startDateError = 'Start Date is required';
        } else if (this.startDate < this.today) {
            this.startDateError = 'Start Date cannot be in the past';
        } else if (this.startDate.startsWith(' ')) {
            this.startDateError = 'Cannot start with space';
            this.startDate = this.startDate.trimStart(); // auto-remove leading spaces
            event.target.value = this.startDate;
        } else {
            this.startDateError = '';
        }
        this.startDateClass = this.startDateError ? 'slds-has-error' : '';
        if (this.endDate) this.validateEndDate();
        if (this.assessmentDate) this.validateAssessmentDate();
    }
    handleStartDateBlur(event) {
        this.handleStartDateChange(event);
        if (this.startDateError) event.target.focus();
    }
    handleEndDateChange(event) {
        this.endDate = event.target.value;
        this.validateEndDate();
        this.calculateStatus();
        if (this.assessmentDate) this.validateAssessmentDate();
    }
    handleEndDateBlur(event) {
        this.handleEndDateChange(event);
        if (this.endDateError) event.target.focus();
    }
    validateEndDate() {
        if (!this.endDate) {
            this.endDateError = 'End Date is required';
        } else if (this.startDate && this.endDate < this.startDate) {
            this.endDateError = 'End Date cannot be before Start Date';
        } else if (this.endDate.startsWith(' ')) {
            this.endDateError = 'Cannot start with space';
            this.endDate = this.endDate.trimStart();
        } else {
            this.endDateError = '';
        }
         this.endDateClass = this.endDateError ? 'slds-has-error' : '';
    }
    calculateStatus() {
        if (!this.startDate) {
            this.status = '';
            return;
        }
        const today = new Date().toISOString().split('T')[0]; // yyyy-mm-dd
        const start = this.startDate;
        const end = this.endDate;
        if (today < start) {
            this.status = 'Not Started';
        } else if (end && today > end) {
            this.status = 'Completed';
        } else {
            this.status = 'In Progress';
        }
    }
    handleAssessmentDateChange(event) {
        this.assessmentDate = event.target.value.trim();
        this.validateAssessmentDate();
    }
    handleAssessmentDateBlur(event) {
        this.handleAssessmentDateChange(event);
        if (this.assessmentDateError) event.target.focus();
    }
    validateAssessmentDate() {
        if (!this.assessmentDate) {
            this.assessmentDateError = '';
        }else if (this.assessmentDate.startsWith(' ')) {
        this.assessmentDateError = 'Assessment Date cannot start with space';
        this.assessmentDate = this.assessmentDate.trimStart(); // auto-fix
        } else if (this.startDate && this.assessmentDate < this.startDate) {
            this.assessmentDateError = 'Assessment Date cannot be before Start Date';
        } else if (this.endDate && this.assessmentDate > this.endDate) {
            this.assessmentDateError = 'Assessment Date cannot be after End Date';
        } else {
            this.assessmentDateError = '';
        }
        this.assessmentDateClass = this.assessmentDateError ? 'slds-has-error' : '';
    }
    handleRemarksChange(event) {
       this.remarks = event.target.value;
        if (this.remarks.startsWith(' ')) {
            this.remarksError = 'Remarks cannot start with space';
        } else {
            this.remarksError = '';
        }
    }
    handleDescriptionChange(event) {
        this.description = event.target.value;
    }
    handleDescriptionPaste(event) {
        const clipboardData = event.clipboardData || window.clipboardData;
        if (!clipboardData) return;
        const items = clipboardData.items;
        if (!items) return;
        for (let i = 0; i < items.length; i++) {
            const item = items[i];
            if (item.type.indexOf('image') !== -1) {
                const file = item.getAsFile();
                const reader = new FileReader();
                reader.onload = (e) => {
                    this.description += `<img src="${e.target.result}" alt="Pasted Image"/>`;
                };
                reader.readAsDataURL(file);
                event.preventDefault();
            }
        }
    }
    // ----------- FORM SUBMIT --------------
    handleSubmit(event) {
        this.isSubmitting = true;
        event.preventDefault();
        this.calculateStatus();
        if (this.trainingNameError || !this.trainingName ||
            this.startDateError || !this.startDate ||
            this.endDateError || !this.endDate ||
            this.assessmentDateError || this.remarksError) {
            this.showToast('Error', 'Please fix all validation errors before submitting', 'error');
            this.isSubmitting = false;
            return;
        }
        const fields = event.detail.fields;
        fields.Description__c = this.description;
        fields.Training_Name__c = this.trainingName;
        fields.Start_Date__c = this.startDate;
        fields.End_Date__c = this.endDate;
        fields.Assessment_Date__c = this.assessmentDate;
        fields.Remarks__c = this.remarks;
        fields.Status__c = this.status;
        this.template.querySelector('lightning-record-edit-form').submit(fields);
    }
    handleSuccess(event) {
        this.createdRecordId = event.detail.id;
        this.isSubmitting = false;
        this.showToast('Success', 'Training record created successfully!', 'success');
      // :white_tick: Navigate to the Training Schedule Lightning Page
   // Delay navigation to ensure record is fully committed
this[NavigationMixin.Navigate]({
    type: 'standard__navItemPage',
    attributes: {
        apiName: 'Training_Details_Form' // Lightning App Page API Name
    },
    state: {
        c__recordId: this.createdRecordId
    }
});
    }
    async handleUploadFinished(event) {
        const uploadedFiles = event.detail.files;
       if (uploadedFiles.length > 0) {
         try {
                const contentVersionId = uploadedFiles[0].contentVersionId;
                const contentDocumentId = await getContentDocumentId({ contentVersionId });
                const previewUrl = `/lightning/r/ContentDocument/${contentDocumentId}/view`;
                const downloadUrl = `/sfc/servlet.shepherd/version/download/${contentVersionId}`;
                this.description += `<p>
                    <a href="${previewUrl}" target="_blank">Preview: ${uploadedFiles[0].name}</a> |
                    <a href="${downloadUrl}" target="_blank">Download</a>
                </p>`;
                await saveDescription({ recordId: this.createdRecordId, description: this.description });
                this.showToast('Success', 'File links added to description with preview and download', 'success');
            } catch (error) {
                this.showToast('Error', 'Failed to add file links: ' + this.getErrorMessage(error), 'error');
            }
        }
    this.showToast('Upload Complete', `${uploadedFiles.length} file(s) uploaded successfully.`, 'success');
// Call Apex to send the notification email
        try {
            await sendEmail({ trainingId: this.createdRecordId });
            this.showToast('Email Sent', 'Training details sent to Employee.', 'success');
        } catch (error) {
            this.showToast('Email Error', 'Training created, but failed to send email.', 'error');
        }
        // Reset form after everything
        this.resetForm();
    }
    resetForm() {
        this.createdRecordId = null;
        this.description = '';
        this.trainingName = '';
        this.startDate = '';
        this.endDate = '';
        this.assessmentDate = '';
        this.remarks = '';
        this.trainingNameError = '';
        this.startDateError = '';
        this.endDateError = '';
        this.assessmentDateError = '';
        this.remarksError = '';
        this.template.querySelectorAll('lightning-input, lightning-textarea, lightning-input-rich-text')
            .forEach(input => { input.value = ''; });
    }
// Helper method to show toast
showToast(title, message, variant) {
    this.dispatchEvent(
        new ShowToastEvent({
            title,
            message,
            variant,
        }),
    );
}
    handleError(event) {
                this.isSubmitting = false;
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Error Creating Record',
                message: event.detail.message,
                variant: 'error',
            })
        );
    }
}