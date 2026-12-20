import { LightningElement,track, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { CurrentPageReference } from 'lightning/navigation';
import getTrainingDetail from
'@salesforce/apex/TrainingScheduleController.getTrainingDetail';
export default class TrainingScheduleForm extends LightningElement {
@track trainingDetail;
recordId;
columns = [
{ label: 'Training Program', fieldName: 'Skills__c' },
{ label: 'Start Date', fieldName: 'Start_Date__c', type: 'date' },
{ label: 'End Date', fieldName: 'End_Date__c', type: 'date' },
{ label: 'Status', fieldName: 'Assessment_Status__c' }
];
// Get recordId from page state
@wire(CurrentPageReference)
wiredPageRef(currentPageReference) {
if (currentPageReference && currentPageReference.state.c__recordId) {
this.recordId = currentPageReference.state.c__recordId;
}
}
connectedCallback() {
if (this.recordId) {
this.loadTrainingDetail();
} else {
// Delay a bit to ensure navigation state is ready
setTimeout(() => {
if (this.recordId) this.loadTrainingDetail();
}, 200);
}
}
loadTrainingDetail() {
getTrainingDetail({ trainingDetailId: this.recordId })
.then(result => {
this.trainingDetail = result;
})
.catch(error => {
this.showToast('Error', error.body ? error.body.message :
error.message, 'error');
});
}
get trainingRows() {
return this.trainingDetail ? [this.trainingDetail] : [];
}
showToast(title, message, variant) {
this.dispatchEvent(new ShowToastEvent({ title, message, variant }));
}
}