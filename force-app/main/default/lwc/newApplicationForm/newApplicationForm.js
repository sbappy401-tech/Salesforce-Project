import { LightningElement } from 'lwc';
import { CurrentPageReference } from 'lightning/navigation';
import { wire } from 'lwc';

export default class NewApplicationForm extends LightningElement {
    recordId;

    @wire(CurrentPageReference)
    getStateParameters(currentPageReference) {
        if (currentPageReference) {
            this.recordId = currentPageReference.state.recordId;
        }
    }
}