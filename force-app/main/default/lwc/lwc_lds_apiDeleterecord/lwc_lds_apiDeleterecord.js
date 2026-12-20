import { LightningElement,api } from 'lwc';
import {deleteRecord} from 'lightning/uiRecordApi';
import { NavigationMixin } from "lightning/navigation";

export default class Lwc_lds_apiDeleterecord extends LightningElement
 {
   @api recordId;

   del(event)
   {
    deleteRecord(this.recordId).then(response=>{
        window.location.href = '/lightning/o/Account/list';
    }).catch(error=>{});
   }
}